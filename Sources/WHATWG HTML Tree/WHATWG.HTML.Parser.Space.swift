#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        enum Space {
            case html
            case svg
            case mathml
            case other
        }
    }

    extension WHATWG.HTML.Parser.Space {

        init(_ namespace: WHATWG.DOM.Namespace?) {
            self =
                switch namespace {
                case .html: .html
                case .svg: .svg
                case .mathml: .mathml
                default: .other
                }
        }
    }
#endif
