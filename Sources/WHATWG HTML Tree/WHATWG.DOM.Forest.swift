#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.DOM.Forest {

        func isQuirks(_ node: WHATWG.DOM.Node) -> Bool {
            var isQuirks = false
            if case .document(let document) = self[document(of: node)] { isQuirks = document.mode == .quirks }
            return isQuirks
        }
    }
#endif
