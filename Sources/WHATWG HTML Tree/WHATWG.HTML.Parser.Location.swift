#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Location: Equatable {

            let parent: WHATWG.DOM.Node

            let reference: WHATWG.DOM.Node?

            init(_ parent: WHATWG.DOM.Node, before reference: WHATWG.DOM.Node? = nil) {
                self.parent = parent
                self.reference = reference
            }
        }
    }
#endif
