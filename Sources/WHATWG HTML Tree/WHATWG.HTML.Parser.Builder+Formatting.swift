#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func format(_ node: WHATWG.DOM.Node, _ tag: WHATWG.HTML.Parser.Tag) {
            var alike = 0
            var position = formatting.count
            var earliest = position
            while position > 0, let entry = formatting[position - 1] {
                position -= 1
                guard entry.resembles(tag) else { continue }
                alike += 1
                earliest = position
            }
            if alike >= 3 {
                formatting.remove(at: earliest)
            }
            formatting.append(WHATWG.HTML.Parser.Formatting(node: node, tag: tag))
        }

        mutating func reconstruct() {
            var position = formatting.count
            while position > 0, let entry = formatting[position - 1], !stack.contains(entry.node) { position -= 1 }
            while position < formatting.count {
                if let entry = formatting[position] {
                    let node = push(entry.tag)
                    place(node, as: entry.node)
                    formatting[position] = WHATWG.HTML.Parser.Formatting(node: node, tag: entry.tag)
                }
                position += 1
            }
        }

        mutating func clearFormatting() {
            while let entry = formatting.popLast(), entry != nil {}
        }

        func formattingPosition(_ name: WHATWG.HTML.Parser.Name.Known) -> Int? {
            var position = formatting.count
            while position > 0, let entry = formatting[position - 1] {
                position -= 1
                if entry.tag.name.known == name { return position }
            }
            return nil
        }

        func formattingPosition(of node: WHATWG.DOM.Node) -> Int? {
            formatting.lastIndex { $0?.node == node }
        }

        mutating func adopt(_ tag: WHATWG.HTML.Parser.Tag) {
            flush()
            if let current = stack.current, current.isHTML(tag.name), formattingPosition(of: current.node) == nil {
                stack.pop()
                return
            }
            for _ in 0..<8 {
                guard let position = formattingPosition(tag.name.known), let entry = formatting[position] else {
                    endOther(tag)
                    return
                }
                guard let opened = stack.position(of: entry.node) else {
                    report()
                    formatting.remove(at: position)
                    return
                }
                guard opened >= stack.floor(.element) else {
                    report()
                    return
                }
                if stack.current?.node != entry.node {
                    report()
                }
                guard let block = stack.elements[opened...].firstIndex(where: \.isSpecial) else {
                    stack.pop(through: opened)
                    formatting.remove(at: position)
                    return
                }
                adopt(entry, at: opened, below: block)
            }
        }

        private mutating func adopt(_ entry: WHATWG.HTML.Parser.Formatting, at opened: Int, below block: Int) {
            let elements = stack.elements
            let furthest = elements[block]
            var kept: [WHATWG.HTML.Parser.Opened] = []
            var last = furthest.node
            var bookmark: WHATWG.DOM.Node?
            var count = 0
            for element in elements[(opened + 1)..<block].reversed() {
                count += 1
                guard let position = formattingPosition(of: element.node), let formatted = formatting[position] else {
                    continue
                }
                guard count <= 3 else {
                    formatting.remove(at: position)
                    continue
                }
                let node = create(formatted.tag, in: elements[opened - 1].node)
                place(node, as: formatted.node)
                formatting[position] = WHATWG.HTML.Parser.Formatting(node: node, tag: formatted.tag)
                kept.append(WHATWG.HTML.Parser.Opened(node, formatted.tag.name, .html, integration: nil))
                bookmark = bookmark ?? node
                move(last, to: WHATWG.HTML.Parser.Location(node))
                last = node
            }
            move(last, to: place(in: elements[opened - 1]))
            let node = create(entry.tag, in: furthest.node)
            place(node, as: entry.node)
            while let child = tree.forest.first(in: furthest.node) {
                move(child, to: WHATWG.HTML.Parser.Location(node))
            }
            move(node, to: WHATWG.HTML.Parser.Location(furthest.node))
            let replacement = WHATWG.HTML.Parser.Formatting(node: node, tag: entry.tag)
            if let bookmark, let position = formattingPosition(of: bookmark) {
                formatting.insert(replacement, at: position + 1)
                if let old = formattingPosition(of: entry.node) {
                    formatting.remove(at: old)
                }
            } else if let old = formattingPosition(of: entry.node) {
                formatting[old] = replacement
            }
            let added = WHATWG.HTML.Parser.Opened(node, entry.tag.name, .html, integration: nil)
            stack.replace(from: opened, with: Array(kept.reversed()) + [furthest, added] + elements[(block + 1)...])
        }

        private mutating func move(_ node: WHATWG.DOM.Node, to location: WHATWG.HTML.Parser.Location) {
            tree.forest.remove(node)
            insert(node, at: location)
        }
    }
#endif
