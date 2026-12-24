#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        enum Integration {
            case html
            case text
        }
    }

    extension WHATWG.HTML.Parser.Integration {

        init?(_ name: String, _ space: WHATWG.HTML.Parser.Space, encoding: String?) {
            switch (space, name) {
            case (.svg, "foreignObject"), (.svg, "desc"), (.svg, "title"):
                self = .html

            case (.mathml, "mi"), (.mathml, "mo"), (.mathml, "mn"), (.mathml, "ms"), (.mathml, "mtext"):
                self = .text

            case (.mathml, "annotation-xml"):
                guard let encoding, encoding.matches("text/html") || encoding.matches("application/xhtml+xml")
                else { return nil }
                self = .html

            default:
                return nil
            }
        }
    }
#endif
