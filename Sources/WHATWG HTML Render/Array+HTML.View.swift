#if Render
    import Renderer
    public import WHATWG_HTML

    extension Array: WHATWG.HTML.View where Element: WHATWG.HTML.View {}
#endif
