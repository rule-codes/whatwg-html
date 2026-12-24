#if Tree
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Token.Tag {

        var isHidden: Bool {
            self[attribute: "type"]?.matches("hidden") ?? false
        }

        var breaksOut: Bool {
            guard name == "font" else { return Self.breakouts.contains(name) }
            return attributes.contains { $0.name == "color" || $0.name == "face" || $0.name == "size" }
        }

        private static let breakouts: Set<String> = [
            "b", "big", "blockquote", "body", "br", "center", "code", "dd", "div", "dl", "dt", "em", "embed", "h1",
            "h2", "h3", "h4", "h5", "h6", "head", "hr", "i", "img", "li", "listing", "menu", "meta", "nobr", "ol",
            "p", "pre", "ruby", "s", "small", "span", "strong", "strike", "sub", "sup", "table", "tt", "u", "ul",
            "var",
        ]
    }
#endif
