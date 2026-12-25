#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func text(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .characters:
                return annotate(event)

            case .finish:
                report()
                stack.pop()
                mode = original
                return .again

            case .end:
                stack.pop()
                mode = original
                return .done

            case .doctype, .start, .comment, .instruction, .null:
                return .done
            }
        }

        mutating func inTable(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .null, .space, .characters:
                guard isCurrent(oneOf: Self.fostering) else { return foster(event) }
                tableText = ""
                tablePieces = []
                original = mode
                mode = .inTableText
                return .again

            case .comment, .instruction:
                return annotate(event)

            case .doctype:
                return reported()

            case .start(let tag):
                return startInTable(tag, event)

            case .end(let tag):
                switch tag.name.known {
                case .table:
                    guard let position = stack.last(.table, in: .table) else { return reported() }
                    stack.pop(through: position)
                    resetMode()
                    return .done

                case .body, .caption, .col, .colgroup, .html, .tbody, .td, .tfoot, .th, .thead, .tr:
                    return reported()

                case .template:
                    return inHead(event)

                default:
                    return foster(event)
                }

            case .finish:
                return inBody(event)
            }
        }

        private mutating func startInTable(
            _ tag: WHATWG.HTML.Parser.Tag,
            _ event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch tag.name.known {
            case .caption:
                clear(to: Self.table)
                formatting.append(nil)
                open(tag)
                mode = .inCaption

            case .colgroup:
                clear(to: Self.table)
                open(tag)
                mode = .inColumnGroup

            case .col:
                clear(to: Self.table)
                open(.colgroup)
                mode = .inColumnGroup
                return .again

            case .tbody, .tfoot, .thead:
                clear(to: Self.table)
                open(tag)
                mode = .inTableBody

            case .td, .th, .tr:
                clear(to: Self.table)
                open(.tbody)
                mode = .inTableBody
                return .again

            case .table:
                report()
                guard let position = stack.last(.table, in: .table) else { return .done }
                stack.pop(through: position)
                resetMode()
                return .again

            case .style, .script, .template:
                return inHead(event)

            case .input where tag.isHidden:
                report()
                openVoid(tag)

            case .form:
                report()
                guard form == nil || isInTemplate else { return .done }
                let node = open(tag)
                if !isInTemplate {
                    form = node
                }
                stack.pop()

            default:
                return foster(event)
            }
            return .done
        }

        private mutating func foster(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            report()
            isFostering = true
            defer { isFostering = false }
            return inBody(event)
        }

        mutating func inTableText(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .null:
                return reported()

            case .space(let text), .characters(let text):
                tableText += text
                tablePieces.join(pieces)
                return .done

            default:
                let text = Substring(tableText)
                tableText = ""
                pieces = tablePieces
                if text.utf8.allSatisfy(\.isHTMLWhitespace) {
                    insert(text)
                } else {
                    _ = foster(.characters(text))
                }
                mode = original
                return .again
            }
        }

        mutating func inCaption(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .end(let tag) where tag.name.known == .caption:
                return closeCaption(then: .done)

            case .start(let tag) where Self.structure.contains(tag.name.known):
                return closeCaption(then: .again)

            case .end(let tag) where tag.name.known == .table:
                return closeCaption(then: .again)

            case .end(let tag) where Self.structure.contains(tag.name.known) || tag.name.known == .body || tag.name.known == .html:
                return reported()

            default:
                return inBody(event)
            }
        }

        private mutating func closeCaption(then step: WHATWG.HTML.Parser.Step) -> WHATWG.HTML.Parser.Step {
            guard let position = stack.last(.caption, in: .table) else { return reported() }
            close(to: position)
            clearFormatting()
            mode = .inTable
            return step
        }

        mutating func inColumnGroup(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .comment, .instruction:
                return annotate(event)

            case .doctype:
                return reported()

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .start(let tag) where tag.name.known == .col:
                openVoid(tag)
                return .done

            case .end(let tag) where tag.name.known == .col:
                return reported()

            case .start(let tag) where tag.name.known == .template:
                return inHead(event)

            case .end(let tag) where tag.name.known == .template:
                return inHead(event)

            case .finish:
                return inBody(event)

            default:
                guard isCurrent(.colgroup) else { return reported() }
                stack.pop()
                mode = .inTable
                if case .end(let tag) = event, tag.name.known == .colgroup { return .done }
                return .again
            }
        }

        mutating func inTableBody(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .start(let tag) where tag.name.known == .tr:
                clear(to: Self.body)
                open(tag)
                mode = .inRow
                return .done

            case .start(let tag) where tag.name.known == .th || tag.name.known == .td:
                report()
                clear(to: Self.body)
                open(.tr)
                mode = .inRow
                return .again

            case .end(let tag) where Self.sections.contains(tag.name.known):
                guard stack.last(tag.name, in: .table) != nil else { return reported() }
                clear(to: Self.body)
                stack.pop()
                mode = .inTable
                return .done

            case .start(let tag) where Self.structure.contains(tag.name.known):
                return closeSection()

            case .end(let tag) where tag.name.known == .table:
                return closeSection()

            case .end(let tag) where Self.structure.contains(tag.name.known) || tag.name.known == .body || tag.name.known == .html:
                return reported()

            default:
                return inTable(event)
            }
        }

        private mutating func closeSection() -> WHATWG.HTML.Parser.Step {
            guard stack.last(oneOf: Self.sections, in: .table) != nil else { return reported() }
            clear(to: Self.body)
            stack.pop()
            mode = .inTable
            return .again
        }

        mutating func inRow(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .start(let tag) where tag.name.known == .th || tag.name.known == .td:
                clear(to: Self.row)
                open(tag)
                mode = .inCell
                formatting.append(nil)
                return .done

            case .end(let tag) where tag.name.known == .tr:
                return closeRow(then: .done)

            case .start(let tag) where Self.structure.contains(tag.name.known):
                return closeRow(then: .again)

            case .end(let tag) where tag.name.known == .table:
                return closeRow(then: .again)

            case .end(let tag) where Self.sections.contains(tag.name.known):
                guard stack.last(tag.name, in: .table) != nil else { return reported() }
                guard stack.last(.tr, in: .table) != nil else { return .done }
                return closeRow(then: .again)

            case .end(let tag) where Self.structure.contains(tag.name.known) || tag.name.known == .body || tag.name.known == .html:
                return reported()

            default:
                return inTable(event)
            }
        }

        private mutating func closeRow(then step: WHATWG.HTML.Parser.Step) -> WHATWG.HTML.Parser.Step {
            guard stack.last(.tr, in: .table) != nil else { return reported() }
            clear(to: Self.row)
            stack.pop()
            mode = .inTableBody
            return step
        }

        mutating func inCell(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .end(let tag) where tag.name.known == .td || tag.name.known == .th:
                guard let position = stack.last(tag.name, in: .table) else { return reported() }
                close(to: position)
                clearFormatting()
                mode = .inRow
                return .done

            case .start(let tag) where Self.structure.contains(tag.name.known):
                return closeCell()

            case .end(let tag) where Self.sections.contains(tag.name.known) || tag.name.known == .table || tag.name.known == .tr:
                guard stack.last(tag.name, in: .table) != nil else { return reported() }
                return closeCell()

            case .end(let tag) where Self.structure.contains(tag.name.known) || tag.name.known == .body || tag.name.known == .html:
                return reported()

            default:
                return inBody(event)
            }
        }

        private mutating func closeCell() -> WHATWG.HTML.Parser.Step {
            guard let position = stack.last(oneOf: [.td, .th], in: .table) else { return reported() }
            close(to: position)
            clearFormatting()
            mode = .inRow
            return .again
        }

        static let structure: WHATWG.HTML.Parser.Names = [
            .caption, .col, .colgroup, .tbody, .td, .tfoot, .th, .thead, .tr,
        ]

        static let fostering: WHATWG.HTML.Parser.Names = [.table, .tbody, .template, .tfoot, .thead, .tr]

        static let sections: WHATWG.HTML.Parser.Names = [.tbody, .tfoot, .thead]

        static let table: WHATWG.HTML.Parser.Names = [.table, .template, .html]

        static let body: WHATWG.HTML.Parser.Names = [.tbody, .tfoot, .thead, .template, .html]

        static let row: WHATWG.HTML.Parser.Names = [.tr, .template, .html]
    }
#endif
