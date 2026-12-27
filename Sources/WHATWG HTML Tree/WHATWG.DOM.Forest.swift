#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.DOM.Forest {

        func isQuirks(_ node: WHATWG.DOM.Node) -> Bool {
            let content = document(of: node).flatMap { self[$0] }
            return if case .document(let properties) = content, properties.mode == .quirks { true } else { false }
        }
    }
#endif
