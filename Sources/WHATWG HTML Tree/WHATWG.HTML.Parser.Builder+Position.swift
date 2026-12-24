#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func placeTag(_ node: WHATWG.DOM.Node) {
            guard let attributes = tokenizer.positions, stack.closing == nil, stack.closed == nil else { return }
            positions?[node] = .tags(
                WHATWG.HTML.Position.Tags(opening: tokenizer.range, attributes: attributes)
            )
        }

        mutating func place(_ copy: WHATWG.DOM.Node, as node: WHATWG.DOM.Node) {
            guard let position = positions?[node] else { return }
            positions?[copy] = position.reopened
        }

        mutating func cover(from offset: Int, _ run: Substring, isLast: Bool) -> Int {
            guard positions != nil else { return offset }
            let end = offset + run.utf8.count
            let start = offset == 0 ? tokenizer.range.lowerBound : tokenizer.position(of: offset)
            pieces = [start..<(isLast ? tokenizer.range.upperBound : tokenizer.position(of: end))]
            return end
        }
    }
#endif
