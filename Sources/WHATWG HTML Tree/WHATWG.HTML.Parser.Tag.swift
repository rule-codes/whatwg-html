#if Tree
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser {

        struct Tag {

            var name: Name

            let attributes: [WHATWG.HTML.Token.Attribute]

            let selfClosing: Bool
        }
    }

    extension WHATWG.HTML.Parser.Tag {

        init(_ tag: WHATWG.HTML.Token.Tag) {
            self.init(name: WHATWG.HTML.Parser.Name(tag.name), attributes: tag.attributes, selfClosing: tag.selfClosing)
        }

        init(_ name: WHATWG.HTML.Parser.Name.Known) {
            self.init(name: WHATWG.HTML.Parser.Name(name), attributes: [], selfClosing: false)
        }

        subscript(attribute name: String) -> String? {
            attributes.first { $0.name.isIdentical(to: name) }?.value
        }

        var isHidden: Bool {
            self[attribute: "type"]?.matches("hidden") ?? false
        }

        var breaksOut: Bool {
            guard name.known == .font else { return Self.breakouts.contains(name.known) }
            return attributes.contains { $0.name == "color" || $0.name == "face" || $0.name == "size" }
        }

        private static let breakouts: WHATWG.HTML.Parser.Names = [
            .b, .big, .blockquote, .body, .br, .center, .code, .dd, .div, .dl, .dt, .em, .embed, .h1, .h2, .h3, .h4, .h5,
            .h6, .head, .hr, .i, .img, .li, .listing, .menu, .meta, .nobr, .ol, .p, .pre, .ruby, .s, .small, .span,
            .strong, .strike, .sub, .sup, .table, .tt, .u, .ul, .var,
        ]
    }
#endif
