#if Render
    import WHATWG_HTML

    protocol Accepting {
        var accept: WHATWG.HTML.Accept.Attribute? { get }
    }
#endif
