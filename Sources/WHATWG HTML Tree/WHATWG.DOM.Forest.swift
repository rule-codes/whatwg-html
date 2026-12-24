#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.DOM.Forest {

        func mode(of node: WHATWG.DOM.Node) -> WHATWG.DOM.Document.Mode {
            guard case .document(let document) = self[document(of: node)] else { return .standard }
            return document.mode
        }
    }
#endif
