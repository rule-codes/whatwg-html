#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func foreign(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .null:
                report()
                pieces = pieces.map { WHATWG.HTML.Position.Piece(range: $0.range, count: 3) }
                insert("\u{FFFD}")

            case .characters:
                isFramesetAllowed = false
                return annotate(event)

            case .space, .comment, .instruction:
                return annotate(event)

            case .doctype:
                report()

            case .start(let tag) where tag.breaksOut:
                return breakOut()

            case .end(let tag) where tag.name.known == .br || tag.name.known == .p:
                return breakOut()

            case .start(let tag):
                openForeign(tag, adjusted?.namespace)
                if tag.selfClosing {
                    stack.pop()
                    isAcknowledged = true
                }

            case .end(let tag):
                return endForeign(tag)

            case .finish:
                break
            }
            return .done
        }

        private mutating func breakOut() -> WHATWG.HTML.Parser.Step {
            report()
            stack.pop(through: stack.island + 1)
            return .direct
        }

        private mutating func endForeign(_ tag: WHATWG.HTML.Parser.Tag) -> WHATWG.HTML.Parser.Step {
            if let current = stack.current, !current.name.text.matches(tag.name.text) {
                report()
            }
            var position = stack.elements.count
            guard position > 1 else { return .done }
            while position > 0 {
                position -= 1
                let element = stack.elements[position]
                if element.space == .html { return .direct }
                if element.name.text.matches(tag.name.text) {
                    stack.pop(through: position)
                    return .done
                }
            }
            return .done
        }
    }
#endif
