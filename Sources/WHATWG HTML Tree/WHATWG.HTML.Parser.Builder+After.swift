#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func inTemplate(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .null, .space, .characters, .comment, .instruction, .doctype:
                return inBody(event)

            case .start(let tag):
                switch tag.name.known {
                case .base, .basefont, .bgsound, .link, .meta, .noframes, .script, .style, .template, .title:
                    return inHead(event)

                case .caption, .colgroup, .tbody, .tfoot, .thead: return resume(in: .inTable)
                case .col: return resume(in: .inColumnGroup)
                case .tr: return resume(in: .inTableBody)
                case .td, .th: return resume(in: .inRow)
                default: return resume(in: .inBody)
                }

            case .end(let tag):
                return tag.name.known == .template ? inHead(event) : reported()

            case .finish:
                guard let position = stack.last(.template) else { return .done }
                report()
                stack.pop(through: position)
                clearFormatting()
                templates.removeLast()
                resetMode()
                return .again
            }
        }

        private mutating func resume(in mode: WHATWG.HTML.Parser.Mode) -> WHATWG.HTML.Parser.Step {
            templates.removeLast()
            templates.append(mode)
            self.mode = mode
            return .again
        }

        mutating func afterBody(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space:
                return inBody(event)

            case .comment(let data):
                insert(comment: data, at: WHATWG.HTML.Parser.Location(stack.elements[0].node))
                return .done

            case .instruction(let instruction):
                insert(instruction, at: WHATWG.HTML.Parser.Location(stack.elements[0].node))
                return .done

            case .doctype:
                return reported()

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .end(let tag) where tag.name.known == .html:
                guard context == nil else { return reported() }
                stack.close(at: 0)
                mode = .afterAfterBody
                return .done

            case .finish:
                return .done

            default:
                report()
                mode = .inBody
                return .again
            }
        }

        mutating func inFrameset(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .comment, .instruction:
                return annotate(event)

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .start(let tag) where tag.name.known == .frameset:
                open(tag)
                return .done

            case .end(let tag) where tag.name.known == .frameset:
                guard stack.elements.count > 1 else { return reported() }
                stack.pop()
                if context == nil, !isCurrent(.frameset) {
                    mode = .afterFrameset
                }
                return .done

            case .start(let tag) where tag.name.known == .frame:
                openVoid(tag)
                return .done

            case .start(let tag) where tag.name.known == .noframes:
                return inHead(event)

            case .finish:
                return stack.elements.count > 1 ? reported() : .done

            default:
                return reported()
            }
        }

        mutating func afterFrameset(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .comment, .instruction:
                return annotate(event)

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .end(let tag) where tag.name.known == .html:
                stack.close(at: 0)
                mode = .afterAfterFrameset
                return .done

            case .start(let tag) where tag.name.known == .noframes:
                return inHead(event)

            case .finish:
                return .done

            default:
                return reported()
            }
        }

        mutating func afterAfterBody(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .comment(let data):
                insert(comment: data, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .instruction(let instruction):
                insert(instruction, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .doctype, .space:
                return inBody(event)

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .finish:
                return .done

            default:
                report()
                mode = .inBody
                return .again
            }
        }

        mutating func afterAfterFrameset(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .comment(let data):
                insert(comment: data, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .instruction(let instruction):
                insert(instruction, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .doctype, .space:
                return inBody(event)

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .start(let tag) where tag.name.known == .noframes:
                return inHead(event)

            case .finish:
                return .done

            default:
                return reported()
            }
        }
    }
#endif
