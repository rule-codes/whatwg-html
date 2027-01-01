#if Tree
    import Foundation
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_Encoding
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WHATWG_HTML_Tree

    @Suite struct `Conformance Tests` {

        @Test(.tags(.`section tree-construction`, .`section parsing-html-fragments`)) func `web-platform-tests: tree construction`() throws {
            let folder = try #require(Bundle.module.resourceURL).appendingPathComponent("Fixtures/web-platform-tests")
            let files = try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
                .filter { $0.pathExtension == "dat" }
            var failures: Set<String> = []
            var count = 0
            for file in files.sorted(by: { $0.path < $1.path }) {
                for test in Case.read(try String(contentsOf: file, encoding: .utf8)) {
                    for scripting in test.scripting {
                        count += 1
                        let actual = try outline(test, scripting)
                        guard actual != test.document else { continue }
                        failures.insert("\(file.lastPathComponent): \(test.data)")
                    }
                }
            }
            #expect(count == 3904)
            #expect(failures == Self.scripted.union(Self.selected))
        }

        private static let scripted: Set<String> = [
            #"scripted_adoption01.dat: <p><b id="A"><script>document.getElementById("A").id = "B"</script></p>TEXT</b>"#,
            #"scripted_ark.dat: <p><font size=4><font size=4><font size=4><script>document.getElementsByTagName("font")[2].setAttribute("size", "5");</script><font size=4><p>X"#,
            "scripted_foster01.dat: <table><tr><script>var t=document.querySelector('table');document.documentElement.remove();document.appendChild(t)</script><b>",
            "scripted_foster01.dat: <table><tr><script>var t=document.querySelector('table');document.documentElement.remove();document.appendChild(t)</script>FOSTERTEXT",
            #"scripted_webkit01.dat: 1<script>document.write("2")</script>3"#,
            #"scripted_webkit01.dat: 1<script>document.write("<script>document.write('2')</scr"+ "ipt><script>document.write('3')</scr" + "ipt>")</script>4"#,
        ]

        private static let selected: Set<String> = [
            "webkit02.dat: <select><button><selectedcontent></button><option>X",
            "webkit02.dat: <select><button><selectedcontent></button><option>X<option selected>Y",
            "webkit02.dat: <select><button><selectedcontent></button><option>X<option>Y",
            "webkit02.dat: <select><button><selectedcontent></button><option>x<i>i<b>ib</i>b",
        ]

        @Test(.tags(.`section determining-the-character-encoding`, .`section changing-the-encoding-while-parsing`), arguments: ["tests1", "tests2", "test-yahoo-jp"])
        func `html5lib-tests: encoding`(file: String) throws {
            let url = try #require(Bundle.module.resourceURL)
                .appendingPathComponent("Fixtures/html5lib-tests/encoding/\(file).dat")
            var count = 0
            for test in Array(try Data(contentsOf: url)).split(after: "#data\n") {
                let parts = test.split(after: "\n#encoding\n")
                guard parts.count == 2 else { continue }
                count += 1
                let label = String(decoding: parts[1].prefix { $0 != 0x0A }, as: UTF8.self)
                let document = WHATWG.HTML.Parser().document(parts[0])
                #expect(document.encoding == WHATWG.Encoding.Encoding(label: label), "\(String(decoding: parts[0], as: UTF8.self))")
            }
            #expect(count > 0)
        }

        @Test(.tags(.`section serialising-html-fragments`), arguments: ["core", "injectmeta", "optionaltags", "options", "whitespace"])
        func `html5lib-tests: serializer`(file: String) throws {
            let url = try #require(Bundle.module.resourceURL)
                .appendingPathComponent("Fixtures/html5lib-tests/serializer/\(file).test")
            let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any]
            var failures: Set<String> = []
            for test in try #require(json?["tests"] as? [[String: Any]]) {
                var tree = WHATWG.HTML.Tree()
                let document = tree.forest.create(WHATWG.DOM.Document(.html))
                let fragment = try tree.forest.create(fragmentIn: document)
                var opened = [fragment]
                for token in try #require(test["input"] as? [[Any]]) {
                    let strings = token.map { $0 as? String ?? "" }
                    let last = try #require(opened.last)
                    switch strings[0] {
                    case "StartTag", "EmptyTag":
                        let isStart = strings[0] == "StartTag"
                        let list = token[isStart ? 3 : 2]
                        let attributes = (list as? [[String: Any]] ?? []).map {
                            WHATWG.DOM.Attribute(.init(local: $0["name"] as? String ?? ""), $0["value"] as? String ?? "")
                        }
                        let name = WHATWG.DOM.Name(local: strings[isStart ? 2 : 1], namespace: .html)
                        let node = try tree.forest.create(name, attributes, in: document)
                        try tree.forest.append(node, to: last)
                        if isStart { opened.append(node) }

                    case "EndTag":
                        if opened.count > 1 { opened.removeLast() }

                    case "Characters":
                        try tree.forest.append(tree.forest.create(text: strings[1], in: document), to: last)

                    case "Comment":
                        try tree.forest.append(tree.forest.create(comment: strings[1], in: document), to: last)

                    case "Doctype":
                        let doctype = try tree.forest.create(try WHATWG.DOM.Doctype(strings[1]), in: document)
                        try tree.forest.append(doctype, to: document)

                    default:
                        Issue.record("unknown token \(strings)")
                    }
                }
                let html = tree.html(in: document) + tree.html(in: fragment)
                let expected = test["expected"] as? [String] ?? []
                if !expected.contains(where: { outline($0) == outline(html) }) {
                    failures.insert(try #require(test["description"] as? String))
                }
            }
            #expect(failures == Self.optional[file])
        }

        private static let optional: [String: Set<String>] = [
            "core": [
                "HTML 4.01 DOCTYPE",
                "HTML 4.01 DOCTYPE without system identifier",
                "IBM DOCTYPE without public identifier",
            ],
            "injectmeta": [
                "head w/robots",
                "head w/robots & charset",
                "head w/title",
                "head w/robots & charset in http-equiv content-type",
                "empytag head",
                "head w/ two meta-charset",
                "head w/meta-charset",
                "head w/ charset in http-equiv content-type",
            ],
            "optionaltags": [
                "body end-tag followed by space character",
                "html end-tag followed by comment",
                "html end-tag followed by space character",
                "head end-tag followed by comment",
                "body end-tag followed by comment",
                "head end-tag followed by space character",
            ],
            "options": [
                "quote_attr_values=true with irrelevant",
                "rcdata",
                "quote_attr_values=true",
            ],
            "whitespace": [
                "bare text with inner spaces",
                "bare text with trailing spaces",
            ],
        ]

        private func outline(_ text: String) -> String {
            let document = WHATWG.HTML.Parser().document(text)
            return document.tree.outline(of: document.node)
        }

        private func outline(_ test: Case, _ scripting: WHATWG.HTML.Scripting) throws -> String {
            let parser = WHATWG.HTML.Parser(scripting: scripting)
            guard let context = test.context else {
                let document = parser.document(test.data)
                return document.tree.outline(of: document.node)
            }
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let parts = context.split(separator: " ")
            let namespace: WHATWG.DOM.Namespace =
                switch parts.count > 1 ? parts[0] : "" {
                case "svg": .svg
                case "math": .mathml
                default: .html
                }
            let name = WHATWG.DOM.Name(local: String(parts.last ?? ""), namespace: namespace)
            let element = try tree.forest.create(name, in: document)
            let fragment = try parser.fragment(test.data, in: element, of: &tree)
            return tree.outline(of: fragment.node)
        }
    }

    extension `Conformance Tests` {

        struct Case {
            var data = ""
            var context: String?
            var document = ""
            var scripting: [WHATWG.HTML.Scripting] = [.enabled, .disabled]

            static func read(_ text: String) -> [Self] {
                var cases: [Self] = []
                var section = ""
                var lines: [String: [String]] = [:]
                func finish() {
                    guard let data = lines["#data"] else { return }
                    var test = Self(data: data.joined(separator: "\n"))
                    test.context = lines["#document-fragment"]?.first
                    var document = lines["#document"] ?? []
                    while document.last?.isEmpty ?? false { document.removeLast() }
                    test.document = document.joined(separator: "\n")
                    if lines["#script-on"] != nil { test.scripting = [.enabled] }
                    if lines["#script-off"] != nil { test.scripting = [.disabled] }
                    cases.append(test)
                }
                for line in text.split(separator: "\n", omittingEmptySubsequences: false).map(String.init) {
                    if line == "#data" {
                        finish()
                        lines = [:]
                    }
                    let isHeading = [
                        "#description", "#data", "#errors", "#new-errors", "#document-fragment", "#document", "#script-on",
                        "#script-off",
                    ].contains(line)
                    if isHeading {
                        section = line
                        lines[section] = []
                    } else {
                        lines[section, default: []].append(line)
                    }
                }
                finish()
                return cases
            }
        }
    }

    extension [UInt8] {

        fileprivate func split(after word: String) -> [[UInt8]] {
            var parts: [[UInt8]] = []
            var rest = self[...]
            while let range = rest.firstRange(of: Array(word.utf8)) {
                parts.append(Array(rest[..<range.lowerBound]))
                rest = rest[range.upperBound...]
            }
            return parts + [Array(rest)]
        }
    }

    extension WHATWG.HTML.Tree {

        func outline(of node: WHATWG.DOM.Node) -> String {
            var lines: [String] = []
            for child in forest.children(of: node) { outline(child, "| ", into: &lines) }
            return lines.joined(separator: "\n")
        }

        private func outline(_ node: WHATWG.DOM.Node, _ indent: String, into lines: inout [String]) {
            switch forest[node] {
            case .document, .fragment, .section, nil: break
            case .text(let data): lines.append("\(indent)\"\(data)\"")
            case .comment(let data): lines.append("\(indent)<!-- \(data) -->")
            case .instruction(let instruction): lines.append("\(indent)<?\(instruction.target) \(instruction.data)?>")

            case .doctype(let doctype):
                let hasIDs = !doctype.publicID.isEmpty || !doctype.systemID.isEmpty
                let ids = hasIDs ? " \"\(doctype.publicID)\" \"\(doctype.systemID)\"" : ""
                lines.append("\(indent)<!DOCTYPE \(doctype.name)\(ids)>")

            case .element(let element):
                lines.append("\(indent)<\(element.name.outline)>")
                let attributes = element.attributes.map { ($0.name.outline, $0.value) }
                    .sorted { $0.0.utf16.lexicographicallyPrecedes($1.0.utf16) }
                for (name, value) in attributes { lines.append("\(indent)  \(name)=\"\(value)\"") }
                if let contents = contents(of: node) {
                    lines.append("\(indent)  content")
                    for child in forest.children(of: contents) { outline(child, indent + "    ", into: &lines) }
                }
                for child in forest.children(of: node) { outline(child, indent + "  ", into: &lines) }
            }
        }
    }

    extension WHATWG.DOM.Name {

        var outline: String {
            switch namespace {
            case .svg: "svg \(local)"
            case .mathml: "math \(local)"
            case .xlink: "xlink \(local)"
            case .xml: "xml \(local)"
            case .xmlns: "xmlns \(local)"
            default: local
            }
        }
    }
#endif
