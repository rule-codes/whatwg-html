#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser {

        struct Opened {

            let node: WHATWG.DOM.Node

            let name: WHATWG.HTML.Parser.Name

            let namespace: WHATWG.DOM.Namespace?

            let space: Space

            let integration: Integration?

            let isSpecial: Bool

            let isScope: Bool

            init(
                _ node: WHATWG.DOM.Node,
                _ name: WHATWG.HTML.Parser.Name,
                _ namespace: WHATWG.DOM.Namespace?,
                integration: Integration?
            ) {
                self.node = node
                self.name = name
                self.namespace = namespace
                self.space = Space(namespace)
                self.integration = integration
                switch space {
                case .html:
                    self.isSpecial = Self.special.contains(name.known)
                    self.isScope = Self.scopes.contains(name.known)

                case .mathml:
                    self.isSpecial = integration == .text || name.text == "annotation-xml"
                    self.isScope = isSpecial

                case .svg:
                    self.isSpecial = integration == .html
                    self.isScope = isSpecial

                case .other:
                    self.isSpecial = false
                    self.isScope = false
                }
            }
        }
    }

    extension WHATWG.HTML.Parser.Opened {

        init(_ node: WHATWG.DOM.Node, _ element: WHATWG.DOM.Element) {
            let encoding = element.attributes.first { $0.name.qualified == "encoding" }?.value
            self.init(node, WHATWG.HTML.Parser.Name(element.name.local), element.name.namespace, encoding: encoding)
        }

        init(_ node: WHATWG.DOM.Node, _ name: WHATWG.HTML.Parser.Name, _ namespace: WHATWG.DOM.Namespace?, encoding: String?) {
            self.init(
                node,
                name,
                namespace,
                integration: WHATWG.HTML.Parser.Integration(name.text, WHATWG.HTML.Parser.Space(namespace), encoding: encoding)
            )
        }

        func isHTML(_ name: WHATWG.HTML.Parser.Name.Known) -> Bool {
            space == .html && self.name.known == name
        }

        func isHTML(_ name: WHATWG.HTML.Parser.Name) -> Bool {
            space == .html && self.name.isIdentical(to: name)
        }

        func isHTML(oneOf names: WHATWG.HTML.Parser.Names) -> Bool {
            space == .html && names.contains(name.known)
        }

        func content(_ scripting: WHATWG.HTML.Scripting) -> WHATWG.HTML.Tokenizer.Content {
            guard space == .html else { return .data }
            return switch name.known {
            case .title, .textarea: .rcdata
            case .style, .xmp, .iframe, .noembed, .noframes: .rawtext
            case .script: .script
            case .noscript: scripting == .enabled ? .rawtext : .data
            case .plaintext: .plaintext
            default: .data
            }
        }

        static let scopes: WHATWG.HTML.Parser.Names = [
            .applet, .caption, .html, .table, .td, .th, .marquee, .object, .select, .template,
        ]

        static let special: WHATWG.HTML.Parser.Names = [
            .address, .applet, .area, .article, .aside, .base, .basefont, .bgsound, .blockquote, .body, .br,
            .button, .caption, .center, .col, .colgroup, .dd, .details, .dir, .div, .dl, .dt, .embed,
            .fieldset, .figcaption, .figure, .footer, .form, .frame, .frameset, .h1, .h2, .h3, .h4, .h5, .h6,
            .head, .header, .hgroup, .hr, .html, .iframe, .img, .input, .keygen, .li, .link, .listing, .main,
            .marquee, .menu, .meta, .nav, .noembed, .noframes, .noscript, .object, .ol, .p, .param,
            .plaintext, .pre, .script, .search, .section, .select, .source, .style, .summary, .table, .tbody,
            .td, .template, .textarea, .tfoot, .th, .thead, .title, .tr, .track, .ul, .wbr, .xmp,
        ]
    }
#endif
