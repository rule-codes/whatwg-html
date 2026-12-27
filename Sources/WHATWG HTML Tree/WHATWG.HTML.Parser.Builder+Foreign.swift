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
                pieces = pieces.map { WHATWG.HTML.Position.Piece($0.range, 3) }
                insert("\u{FFFD}")

            case .characters:
                isFramesetAllowed = false
                return annotate(event)

            case .space, .comment, .instruction, .finish:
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
            }
            return .done
        }

        private mutating func breakOut() -> WHATWG.HTML.Parser.Step {
            report()
            stack.pop(through: stack.island &+ 1)
            return .direct
        }

        private mutating func endForeign(_ tag: WHATWG.HTML.Parser.Tag) -> WHATWG.HTML.Parser.Step {
            if let current = stack.current, !current.name.text.matches(tag.name.text) {
                report()
            }
            guard stack.elements.count > 1 else { return .done }
            let position = stack.elements.lastIndex { $0.space == .html || $0.name.text.matches(tag.name.text) }
            guard let position, let element = stack[position], element.space != .html else { return .direct }
            stack.pop(through: position)
            return .done
        }
    }
#endif
