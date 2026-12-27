#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_Encoding
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func initial(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space:
                break

            case .comment(let data):
                insert(comment: data, at: WHATWG.HTML.Parser.Location(root))

            case .instruction(let instruction):
                insert(instruction, at: WHATWG.HTML.Parser.Location(root))

            case .doctype(let doctype):
                insert(doctype)
                mode = .beforeHTML

            default:
                report()
                attempt(or: ()) { [root] tree throws(WHATWG.DOM.Error) in
                    try tree.forest.set(.quirks, of: root)
                }
                mode = .beforeHTML
                return .again
            }
            return .done
        }

        private mutating func insert(_ doctype: WHATWG.HTML.Token.Doctype) {
            let name = doctype.name ?? ""
            let system = doctype.systemIdentifier
            if name != "html" || doctype.publicIdentifier != nil || (system != nil && system != "about:legacy-compat") {
                report()
            }
            let node = attempt(or: root) { [root] tree throws(WHATWG.DOM.Error) in
                let content = try WHATWG.DOM.Doctype(
                    name,
                    publicID: doctype.publicIdentifier ?? "",
                    systemID: system ?? ""
                )
                return try tree.forest.create(content, in: root)
            }
            insert(whole: node, at: WHATWG.HTML.Parser.Location(root))
            attempt(or: ()) { [root] tree throws(WHATWG.DOM.Error) in
                try tree.forest.set(doctype.mode, of: root)
            }
        }

        mutating func beforeHTML(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space:
                return .done

            case .doctype:
                return reported()

            case .comment(let data):
                insert(comment: data, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .instruction(let instruction):
                insert(instruction, at: WHATWG.HTML.Parser.Location(root))
                return .done

            case .start(let tag) where tag.name.known == .html:
                open(tag)
                mode = .beforeHead
                return .done

            case .end(let tag) where !Self.reopening.contains(tag.name.known):
                return reported()

            default:
                open(.html)
                mode = .beforeHead
                return .again
            }
        }

        mutating func beforeHead(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space:
                return .done

            case .doctype:
                return reported()

            case .comment, .instruction:
                return annotate(event)

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .start(let tag) where tag.name.known == .head:
                head = open(tag)
                mode = .inHead
                return .done

            case .end(let tag) where !Self.reopening.contains(tag.name.known):
                return reported()

            default:
                head = open(.head)
                mode = .inHead
                return .again
            }
        }

        mutating func annotate(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            if case .comment(let data) = event { insert(comment: data) }
            if case .instruction(let instruction) = event { insert(instruction) }
            if case .space(let text) = event { insert(text) }
            if case .characters(let text) = event { insert(text) }
            return .done
        }

        mutating func inHead(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .comment, .instruction:
                return annotate(event)

            case .doctype:
                return reported()

            case .start(let tag):
                return startInHead(tag, event)

            case .end(let tag) where tag.name.known == .template:
                closeTemplate()
                return .done

            case .end(let tag) where !Self.reopening.contains(tag.name.known):
                return reported()

            case .end(let tag) where tag.name.known == .head:
                stack.pop()
                mode = .afterHead
                return .done

            default:
                stack.pop()
                mode = .afterHead
                return .again
            }
        }

        private mutating func startInHead(
            _ tag: WHATWG.HTML.Parser.Tag,
            _ event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch tag.name.known {
            case .html:
                return inBody(event)

            case .base, .basefont, .bgsound, .link:
                openVoid(tag)

            case .meta:
                openVoid(tag)
                declareEncoding(tag)

            case .title:
                openText(tag, .rcdata)

            case .noframes, .style:
                openText(tag, .rawtext)

            case .noscript where scripting == .enabled:
                openText(tag, .rawtext)

            case .noscript:
                open(tag)
                mode = .inHeadNoscript

            case .script:
                openText(tag, .script)

            case .template:
                open(tag)
                formatting.mark()
                isFramesetAllowed = false
                mode = .inTemplate
                templates.append(.inTemplate)

            case .head:
                return reported()

            default:
                stack.pop()
                mode = .afterHead
                return .again
            }
            return .done
        }

        private mutating func declareEncoding(_ tag: WHATWG.HTML.Parser.Tag) {
            if let label = tag[attribute: "charset"], let found = WHATWG.Encoding.Encoding(label: label) {
                change = sniffed?.change(to: found)
            } else if tag[attribute: "http-equiv"]?.matches("content-type") ?? false,
                let content = tag[attribute: "content"], let found = WHATWG.Encoding.Encoding(content: content.utf8)
            {
                change = sniffed?.change(to: found)
            }
        }

        private mutating func closeTemplate() {
            guard let position = stack.last(.template) else {
                report()
                return
            }
            closeImpliedThoroughly()
            if !isCurrent(.template) {
                report()
            }
            stack.pop(through: position)
            formatting.clear()
            _ = templates.popLast()
            resetMode()
        }

        mutating func inHeadNoscript(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .doctype:
                return reported()

            case .start(let tag) where tag.name.known == .html:
                return inBody(event)

            case .end(let tag) where tag.name.known == .noscript:
                stack.pop()
                mode = .inHead
                return .done

            case .space, .comment, .instruction:
                return inHead(event)

            case .start(let tag) where Self.metadata.contains(tag.name.known):
                return inHead(event)

            case .start(let tag) where tag.name.known == .head || tag.name.known == .noscript:
                return reported()

            case .end(let tag) where tag.name.known != .br:
                return reported()

            default:
                report()
                stack.pop()
                mode = .inHead
                return .again
            }
        }

        mutating func afterHead(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .space, .comment, .instruction:
                return annotate(event)

            case .doctype:
                return reported()

            case .start(let tag):
                return startAfterHead(tag, event)

            case .end(let tag) where tag.name.known == .template:
                return inHead(event)

            case .end(let tag) where !Self.reopening.contains(tag.name.known) || tag.name.known == .head:
                return reported()

            default:
                open(.body)
                isFramesetAllowed = true
                mode = .inBody
                return .again
            }
        }

        private mutating func startAfterHead(
            _ tag: WHATWG.HTML.Parser.Tag,
            _ event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch tag.name.known {
            case .html:
                return inBody(event)

            case .body:
                open(tag)
                isFramesetAllowed = false
                mode = .inBody
                return .done

            case .frameset:
                open(tag)
                mode = .inFrameset
                return .done

            case .base, .basefont, .bgsound, .link, .meta, .noframes, .script, .style, .template, .title:
                report()
                if let head {
                    stack.push(WHATWG.HTML.Parser.Opened(head, WHATWG.HTML.Parser.Name(.head), .html, integration: nil))
                }
                let step = inHead(event)
                if let head { stack.remove(head) }
                return step

            case .head:
                return reported()

            default:
                open(.body)
                isFramesetAllowed = true
                mode = .inBody
                return .again
            }
        }

        static let reopening: WHATWG.HTML.Parser.Names = [.head, .body, .html, .br]

        static let metadata: WHATWG.HTML.Parser.Names = [.basefont, .bgsound, .link, .meta, .noframes, .style]
    }
#endif
