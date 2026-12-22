#if Render
    public import WHATWG_HTML

    extension String {
        public init(_ atRule: WHATWG.HTML.Style.Rule.At) {
            self = atRule.rawValue
        }
    }

    extension String {
        public init(_ pseudo: WHATWG.HTML.Pseudo) {
            self = pseudo.rawValue
        }
    }

    extension String {
        public init(_ selector: WHATWG.HTML.Selector) {
            self = selector.rawValue
        }
    }
#endif
