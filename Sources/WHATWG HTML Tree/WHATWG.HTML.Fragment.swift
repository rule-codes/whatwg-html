#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML {

        public struct Fragment: Sendable {

            public let node: WHATWG.DOM.Node

            public let faults: [Fault]
        }
    }
#endif
