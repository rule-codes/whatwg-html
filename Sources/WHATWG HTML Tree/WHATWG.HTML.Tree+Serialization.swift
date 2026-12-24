#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML

    extension WHATWG.HTML.Tree {

        public func html(in node: WHATWG.DOM.Node, scripting: WHATWG.HTML.Scripting = .disabled) -> String {
            if case .element(let element) = forest[node], element.isVoid { return "" }
            return write(from: child(of: node), through: .siblings, scripting)
        }

        public func html(of node: WHATWG.DOM.Node, scripting: WHATWG.HTML.Scripting = .disabled) -> String {
            switch forest[node] {
            case .document, .fragment: html(in: node, scripting: scripting)
            case .doctype, .element, .text, .section, .instruction, .comment: write(from: node, through: .node, scripting)
            }
        }

        private func child(of node: WHATWG.DOM.Node) -> WHATWG.DOM.Node? {
            if let contents = contents[node] { return forest.first(in: contents) }
            return forest.first(in: node)
        }

        private func write(
            from start: WHATWG.DOM.Node?,
            through extent: Extent,
            _ scripting: WHATWG.HTML.Scripting
        ) -> String {
            var bytes: [UInt8] = []
            var next = start
            var opened: [(node: WHATWG.DOM.Node, name: String)] = []
            while true {
                guard let node = next else {
                    guard let (node, name) = opened.popLast() else { break }
                    bytes.append(contentsOf: "</\(name)>".utf8)
                    next = opened.isEmpty && extent == .node ? nil : forest.next(after: node)
                    continue
                }
                if case .element(let element) = forest[node] {
                    let name = element.tag
                    write(element, name, into: &bytes)
                    if !element.isVoid {
                        opened.append((node, name))
                        next = child(of: node)
                        continue
                    }
                } else {
                    write(node, scripting, into: &bytes)
                }
                next = opened.isEmpty && extent == .node ? nil : forest.next(after: node)
            }
            return String(decoding: bytes, as: UTF8.self)
        }

        private func write(_ element: WHATWG.DOM.Element, _ name: String, into bytes: inout [UInt8]) {
            bytes.append(UInt8(ascii: "<"))
            bytes.append(contentsOf: name.utf8)
            for attribute in element.attributes {
                bytes.append(UInt8(ascii: " "))
                bytes.append(contentsOf: attribute.name.serialized.utf8)
                bytes.append(contentsOf: "=\"".utf8)
                WHATWG.HTML.Escaping.attribute.escape(attribute.value, into: &bytes)
                bytes.append(UInt8(ascii: "\""))
            }
            bytes.append(UInt8(ascii: ">"))
        }

        private func write(_ node: WHATWG.DOM.Node, _ scripting: WHATWG.HTML.Scripting, into bytes: inout [UInt8]) {
            switch forest[node] {
            case .text(let data), .section(let data):
                if let parent = forest.parent(of: node), case .element(let element) = forest[parent],
                    element.isRaw(scripting)
                {
                    bytes.append(contentsOf: data.utf8)
                } else {
                    WHATWG.HTML.Escaping.text.escape(data, into: &bytes)
                }

            case .comment(let data):
                bytes.append(contentsOf: "<!--\(data)-->".utf8)

            case .instruction(let instruction):
                bytes.append(contentsOf: "<?\(instruction.target) \(instruction.data)?>".utf8)

            case .doctype(let doctype):
                bytes.append(contentsOf: "<!DOCTYPE \(doctype.name)>".utf8)

            case .document, .fragment, .element:
                break
            }
        }
    }
#endif
