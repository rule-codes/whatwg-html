#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser.Builder {

        mutating func inBody(_ event: WHATWG.HTML.Parser.Event) -> WHATWG.HTML.Parser.Step {
            switch event {
            case .null, .doctype:
                return reported()

            case .space(let text):
                reconstruct()
                insert(text)

            case .characters(let text):
                reconstruct()
                insert(text)
                isFramesetAllowed = false

            case .comment, .instruction:
                return annotate(event)

            case .start(let tag):
                return start(tag, event)

            case .end(let tag):
                return end(tag, event)

            case .finish:
                guard templates.isEmpty else { return inTemplate(event) }
                reportUnclosed()
            }
            return .done
        }

        private mutating func start(
            _ tag: WHATWG.HTML.Token.Tag,
            _ event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch tag.name {
            case "html":
                report()
                if stack.last("template") == nil, let first = stack.elements.first {
                    merge(tag, into: first.node)
                }

            case "base", "basefont", "bgsound", "link", "meta", "noframes", "script", "style", "template", "title":
                return inHead(event)

            case "body":
                report()
                guard stack.elements.count > 1, stack.elements[1].isHTML("body"), stack.last("template") == nil else { break }
                isFramesetAllowed = false
                merge(tag, into: stack.elements[1].node)

            case "frameset":
                report()
                guard isFramesetAllowed, stack.elements.count > 1, stack.elements[1].isHTML("body") else { break }
                flush()
                tree.forest.remove(stack.elements[1].node)
                stack.pop(through: 1)
                open(tag)
                mode = .inFrameset

            case "address", "article", "aside", "blockquote", "center", "details", "dialog", "dir", "div", "dl",
                "fieldset", "figcaption", "figure", "footer", "header", "hgroup", "main", "menu", "nav", "ol", "p",
                "search", "section", "summary", "ul":
                closeParagraph()
                open(tag)

            case "h1", "h2", "h3", "h4", "h5", "h6":
                closeParagraph()
                if isCurrent(oneOf: Self.headings) {
                    report()
                    stack.pop()
                }
                open(tag)

            case "pre", "listing":
                closeParagraph()
                open(tag)
                skipsNewline = true
                isFramesetAllowed = false

            case "form":
                openForm(tag)

            case "li":
                openItem(tag, closing: ["li"])

            case "dd", "dt":
                openItem(tag, closing: ["dd", "dt"])

            case "plaintext":
                closeParagraph()
                open(tag)
                tokenizer.enter(.plaintext)

            case "a":
                openAnchor(tag)

            case "b", "big", "code", "em", "font", "i", "s", "small", "strike", "strong", "tt", "u":
                reconstruct()
                format(open(tag), tag)

            case "nobr":
                reconstruct()
                if stack.last("nobr", in: .element) != nil {
                    report()
                    adopt(tag)
                    reconstruct()
                }
                format(open(tag), tag)

            case "table":
                if tree.forest.mode(of: root) != .quirks {
                    closeParagraph()
                }
                open(tag)
                isFramesetAllowed = false
                mode = .inTable

            case "image":
                report()
                var tag = tag
                tag.name = "img"
                return start(tag, .start(tag))

            case "caption", "col", "colgroup", "frame", "head", "tbody", "td", "tfoot", "th", "thead", "tr":
                report()

            case "math":
                reconstruct()
                openForeign(tag, .mathml)
                closeForeign(tag)

            case "svg":
                reconstruct()
                openForeign(tag, .svg)
                closeForeign(tag)

            default:
                startContent(tag)
            }
            return .done
        }

        private mutating func startContent(_ tag: WHATWG.HTML.Token.Tag) {
            switch tag.name {
            case "button":
                if let position = stack.last("button", in: .element) {
                    report()
                    closeImplied()
                    stack.pop(through: position)
                }
                reconstruct()
                open(tag)
                isFramesetAllowed = false

            case "applet", "marquee", "object":
                reconstruct()
                open(tag)
                formatting.append(nil)
                isFramesetAllowed = false

            case "area", "br", "embed", "img", "keygen", "wbr":
                reconstruct()
                openVoid(tag)
                isFramesetAllowed = false

            case "param", "source", "track":
                openVoid(tag)

            case "hr":
                closeParagraph()
                if stack.last("select", in: .element) != nil {
                    closeImplied()
                    if stack.last("option", in: .element) != nil || stack.last("optgroup", in: .element) != nil {
                        report()
                    }
                }
                openVoid(tag)
                isFramesetAllowed = false

            case "textarea":
                openText(tag, .rcdata)
                skipsNewline = true
                isFramesetAllowed = false

            case "xmp":
                closeParagraph()
                reconstruct()
                isFramesetAllowed = false
                openText(tag, .rawtext)

            case "iframe":
                isFramesetAllowed = false
                openText(tag, .rawtext)

            case "noembed":
                openText(tag, .rawtext)

            case "noscript" where scripting == .enabled:
                openText(tag, .rawtext)

            case "input", "select", "option", "optgroup":
                startControl(tag)

            case "rb", "rtc", "rp", "rt":
                let isBase = tag.name == "rb" || tag.name == "rtc"
                if stack.last("ruby", in: .element) != nil {
                    closeImplied(except: isBase ? "" : "rtc")
                    if !isCurrent("ruby"), isBase || !isCurrent("rtc") {
                        report()
                    }
                }
                open(tag)

            default:
                reconstruct()
                open(tag)
            }
        }

        private mutating func startControl(_ tag: WHATWG.HTML.Token.Tag) {
            let select = stack.last("select", in: .element)
            switch tag.name {
            case "input", "select":
                if context?.isHTML("select") ?? false {
                    report()
                    return
                }
                if let select {
                    report()
                    stack.pop(through: select)
                    if tag.name == "select" { return }
                }
                reconstruct()
                if tag.name == "select" {
                    open(tag)
                    isFramesetAllowed = false
                } else {
                    openVoid(tag)
                    if !tag.isHidden {
                        isFramesetAllowed = false
                    }
                }

            default:
                if select != nil {
                    closeImplied(except: tag.name == "option" ? "optgroup" : "")
                    let hasGroup = tag.name == "optgroup" && stack.last("optgroup", in: .element) != nil
                    if stack.last("option", in: .element) != nil || hasGroup {
                        report()
                    }
                } else if isCurrent("option") {
                    stack.pop()
                }
                reconstruct()
                open(tag)
            }
        }

        private mutating func openForm(_ tag: WHATWG.HTML.Token.Tag) {
            if form != nil, !isInTemplate {
                report()
                return
            }
            closeParagraph()
            let node = open(tag)
            if !isInTemplate {
                form = node
            }
        }

        private mutating func openItem(_ tag: WHATWG.HTML.Token.Tag, closing names: Set<String>) {
            isFramesetAllowed = false
            if let position = stack.last(oneOf: names), position >= stack.barrier {
                close(to: position, except: stack.elements[position].name)
            }
            closeParagraph()
            open(tag)
        }

        private mutating func openAnchor(_ tag: WHATWG.HTML.Token.Tag) {
            if let position = formattingPosition("a"), let existing = formatting[position] {
                report()
                adopt(tag)
                if let left = formattingPosition(of: existing.node) {
                    formatting.remove(at: left)
                }
                stack.remove(existing.node)
            }
            reconstruct()
            format(open(tag), tag)
        }

        private mutating func closeForeign(_ tag: WHATWG.HTML.Token.Tag) {
            guard tag.selfClosing else { return }
            stack.pop()
            isAcknowledged = true
        }

        private mutating func end(
            _ tag: WHATWG.HTML.Token.Tag,
            _ event: WHATWG.HTML.Parser.Event
        ) -> WHATWG.HTML.Parser.Step {
            switch tag.name {
            case "template":
                return inHead(event)

            case "body", "html":
                guard stack.last("body", in: .element) != nil else { return reported() }
                reportUnclosed()
                stack.close(at: 1)
                mode = .afterBody
                return tag.name == "html" ? .again : .done

            case "address", "article", "aside", "blockquote", "button", "center", "details", "dialog", "dir", "div",
                "dl", "fieldset", "figcaption", "figure", "footer", "header", "hgroup", "listing", "main", "menu", "nav",
                "ol", "pre", "search", "section", "select", "summary", "ul":
                guard let position = stack.last(tag.name, in: .element) else { return reported() }
                close(to: position)

            case "form":
                closeForm()

            case "p":
                if stack.last("p", in: .button) == nil {
                    report()
                    open("p")
                }
                closeParagraph()

            case "li":
                guard let position = stack.last("li", in: .item) else { return reported() }
                close(to: position, except: "li")

            case "dd", "dt":
                guard let position = stack.last(tag.name, in: .element) else { return reported() }
                close(to: position, except: tag.name)

            case "h1", "h2", "h3", "h4", "h5", "h6":
                guard let position = stack.last(oneOf: Self.headings, in: .element) else { return reported() }
                closeImplied()
                if !isCurrent(tag.name) {
                    report()
                }
                stack.pop(through: position)

            case "a", "b", "big", "code", "em", "font", "i", "nobr", "s", "small", "strike", "strong", "tt", "u":
                adopt(tag)

            case "applet", "marquee", "object":
                guard let position = stack.last(tag.name, in: .element) else { return reported() }
                close(to: position)
                clearFormatting()

            case "br":
                report()
                startContent(WHATWG.HTML.Token.Tag(name: "br"))

            default:
                endOther(tag)
            }
            return .done
        }

        private mutating func closeForm() {
            guard !isInTemplate else {
                if let position = stack.last("form", in: .element) {
                    close(to: position)
                } else {
                    report()
                }
                return
            }
            let node = form
            form = nil
            guard let node, let position = stack.position(of: node), position >= stack.floor(.element) else {
                report()
                return
            }
            closeImplied()
            if stack.current?.node != node {
                report()
            }
            stack.remove(node)
        }

        mutating func endOther(_ tag: WHATWG.HTML.Token.Tag) {
            guard let position = stack.last(tag.name), position >= stack.special else {
                report()
                return
            }
            close(to: position, except: tag.name)
        }

        static let headings: Set<String> = ["h1", "h2", "h3", "h4", "h5", "h6"]
    }
#endif
