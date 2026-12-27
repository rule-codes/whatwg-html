#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func format(_ node: WHATWG.DOM.Node, _ tag: WHATWG.HTML.Parser.Tag) {
            formatting.append(WHATWG.HTML.Parser.Formatting(node: node, tag: tag))
        }

        mutating func reconstruct() {
            var position = formatting.firstMissing(in: stack)
            while let entry = formatting[position] {
                let node = push(entry.tag)
                place(node, as: entry.node)
                formatting.replace(at: position, with: WHATWG.HTML.Parser.Formatting(node: node, tag: entry.tag))
                position += 1
            }
        }

        mutating func adopt(_ tag: WHATWG.HTML.Parser.Tag) {
            if let current = stack.current, current.isHTML(tag.name.known), formatting[current.node] == nil {
                stack.pop()
                return
            }
            for _ in 0..<8 {
                guard let entry = formatting.last(tag.name.known) else {
                    endOther(tag)
                    return
                }
                guard stack.contains(entry.node) else {
                    report()
                    formatting.remove(entry.node)
                    return
                }
                guard let opened = stack.position(of: entry.node, in: .element) else {
                    report()
                    return
                }
                if stack.current?.node != entry.node {
                    report()
                }
                guard stack.isUnderSpecial(opened) else {
                    stack.pop(through: opened)
                    formatting.remove(entry.node)
                    return
                }
                var above = stack.take(through: entry.node)
                var between: [WHATWG.HTML.Parser.Opened] = []
                while let element = above.popLast() {
                    if element.isSpecial {
                        adopt(entry, around: between, element)
                        break
                    }
                    between.append(element)
                }
                for element in above.reversed() { stack.push(element) }
            }
        }

        private mutating func adopt(
            _ entry: WHATWG.HTML.Parser.Formatting,
            around between: [WHATWG.HTML.Parser.Opened],
            _ furthest: WHATWG.HTML.Parser.Opened
        ) {
            var kept: [WHATWG.HTML.Parser.Opened] = []
            var last = furthest.node
            var bookmark: WHATWG.DOM.Node?
            var count = 0
            for element in between.reversed() {
                count += 1
                guard let formatted = formatting[element.node] else { continue }
                guard count <= 3 else {
                    formatting.remove(element.node)
                    continue
                }
                let node = create(formatted.tag, in: furthest.node)
                place(node, as: formatted.node)
                formatting.replace(formatted.node, with: WHATWG.HTML.Parser.Formatting(node: node, tag: formatted.tag))
                kept.append(WHATWG.HTML.Parser.Opened(node, formatted.tag.name, .html, integration: nil))
                bookmark = bookmark ?? node
                insert(last, at: WHATWG.HTML.Parser.Location(node))
                last = node
            }
            insert(last, at: place)
            let node = create(entry.tag, in: furthest.node)
            place(node, as: entry.node)
            while let child = tree.forest.first(in: furthest.node) {
                insert(child, at: WHATWG.HTML.Parser.Location(node))
            }
            insert(node, at: WHATWG.HTML.Parser.Location(furthest.node))
            let replacement = WHATWG.HTML.Parser.Formatting(node: node, tag: entry.tag)
            if let bookmark {
                formatting.insert(replacement, after: bookmark)
                formatting.remove(entry.node)
            } else {
                formatting.replace(entry.node, with: replacement)
            }
            for element in kept.reversed() { stack.push(element) }
            stack.push(furthest)
            stack.push(WHATWG.HTML.Parser.Opened(node, entry.tag.name, .html, integration: nil))
        }
    }
#endif
