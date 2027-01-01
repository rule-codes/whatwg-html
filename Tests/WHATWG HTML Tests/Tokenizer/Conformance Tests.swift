import Foundation
import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Conformance Tests` {

    @Test(
        .tags(.`section tokenization`, .`section parse-errors`),
        arguments: [
            "contentModelFlags", "domjs", "entities", "escapeFlag", "namedEntities", "numericEntities",
            "pendingSpecChanges", "test1", "test2", "test3", "test4", "unicodeChars", "unicodeCharsProblematic",
        ]
    )
    func `html5lib-tests: tokens and parse errors`(file: String) throws {
        var failures: Set<String> = []
        for test in try cases(file) {
            for state in test["initialStates"] as? [String] ?? ["Data state"] {
                guard let expected = try expectation(test), let actual = try run(test, in: state) else {
                    failures.insert(try #require(test["description"] as? String))
                    continue
                }
                if expected != actual {
                    failures.insert(try #require(test["description"] as? String))
                }
            }
        }
        #expect(failures == Self.unmet[file] ?? [])
    }

    private static let unmet: [String: Set<String>] = [
        "test3": [
            "<?a a", "<?a a?",
            "<?A A", "<?A A?",
            "<?b b", "<?b b?",
            "<?B B", "<?B B?",
            "<?y y", "<?y y?",
            "<?Y Y", "<?Y Y?",
            "<?z z", "<?z z?",
            "<?Z Z?",
        ],
        "unicodeCharsProblematic": [
            "Invalid Unicode character U+D800", "Invalid Unicode character U+D800 with valid following character",
            "Invalid Unicode character U+DFFF", "Invalid Unicode character U+DFFF with valid preceding character",
        ],
    ]

    private func cases(_ file: String) throws -> [[String: Any]] {
        let url = try #require(Bundle.module.resourceURL)
            .appendingPathComponent("Fixtures/html5lib-tests/tokenizer/\(file).test")
        let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url)) as? [String: Any]
        return try #require(json?["tests"] as? [[String: Any]])
    }

    private func run(_ test: [String: Any], in state: String) throws -> [String]? {
        guard let input = text(try #require(test["input"]), of: test) as? String else { return nil }
        let content: WHATWG.HTML.Tokenizer.Content =
            switch state {
            case "RCDATA state": .rcdata
            case "RAWTEXT state": .rawtext
            case "Script data state": .script
            case "PLAINTEXT state": .plaintext
            case "CDATA section state": .section
            default: .data
            }
        var tokenizer = WHATWG.HTML.Tokenizer(input, in: content, after: test["lastStartTag"] as? String ?? "")
        tokenizer.faults = []
        var lines: [String] = []
        while let token = tokenizer.next() { lines.append(line(token)) }
        for fault in tokenizer.faults ?? [] {
            let before = Array(input.utf8.prefix(fault.offset))
            let text = String(decoding: before, as: UTF8.self).replacing("\r\n", with: "\n").utf16
                .split(omittingEmptySubsequences: false) { $0 == 0x0A || $0 == 0x0D }
            lines.append("\(fault.name?.rawValue ?? "") \(text.count):\((text.last?.count ?? 0) + 1)")
        }
        return lines
    }

    private func line(_ token: WHATWG.HTML.Token) -> String {
        switch token {
        case .doctype(let doctype):
            "DOCTYPE \([doctype.name, doctype.publicIdentifier, doctype.systemIdentifier]) \(!doctype.forceQuirks)"

        case .start(let tag):
            "StartTag \(tag.name) \(tag.attributes.map { "\($0.name)=\($0.value)" }.sorted()) \(tag.selfClosing)"

        case .end(let tag): "EndTag \(tag.name)"
        case .comment(let data): "Comment \(data)"
        case .instruction(let instruction): "ProcessingInstruction \(instruction.target) \(instruction.data)"
        case .text(let text): "Character \(text)"
        }
    }

    private func expectation(_ test: [String: Any]) throws -> [String]? {
        guard let output = text(try #require(test["output"]), of: test) as? [[Any]] else { return nil }
        let tokens = output.map { token -> String in
            let strings = token.map { $0 as? String }
            switch strings[0] {
            case "DOCTYPE": return "DOCTYPE \(Array(strings[1...3])) \(token[4] as? Bool ?? false)"

            case "StartTag":
                let attributes = (token[2] as? [String: String] ?? [:]).map { "\($0)=\($1)" }.sorted()
                return "StartTag \(strings[1] ?? "") \(attributes) \(token.count > 3)"

            default: return strings.compactMap(\.self).joined(separator: " ")
            }
        }
        let errors = (test["errors"] as? [[String: Any]] ?? []).map { error in
            "\(error["code"] ?? "") \(error["line"] ?? ""):\(error["col"] ?? "")"
        }
        return tokens + errors
    }

    private func text(_ value: Any, of test: [String: Any]) -> Any? {
        guard test["doubleEscaped"] as? Bool ?? false else { return value }
        switch value {
        case let string as String: return unescaped(string)

        case let list as [Any]:
            let parts = list.compactMap { text($0, of: test) }
            return parts.count == list.count ? parts : nil

        case let map as [String: Any]:
            var result: [String: Any] = [:]
            for (key, value) in map {
                guard let key = unescaped(key), let value = text(value, of: test) else { return nil }
                result[key] = value
            }
            return result

        default: return value
        }
    }

    private func unescaped(_ string: String) -> String? {
        var units: [UInt16] = []
        var rest = Array(string.utf16)[...]
        while let unit = rest.popFirst() {
            if unit == 0x5C, rest.first == 0x75, rest.count >= 5,
                let value = UInt16(String(decoding: rest.dropFirst().prefix(4), as: UTF16.self), radix: 16)
            {
                units.append(value)
                rest.removeFirst(5)
            } else {
                units.append(unit)
            }
        }
        return String(validating: units, as: UTF16.self)
    }
}
