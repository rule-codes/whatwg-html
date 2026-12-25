#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {

        public struct Fragment: Sendable, Hashable {

            public let node: WHATWG.DOM.Node

            public let forms: [WHATWG.DOM.Node: WHATWG.DOM.Node]

            public let faults: [Fault]

            public let positions: WHATWG.DOM.Node.Table<Position>
        }
    }
#endif
