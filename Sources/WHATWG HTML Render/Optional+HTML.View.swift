#if Render
    import Renderer
    public import WHATWG_HTML

    extension Optional: WHATWG.HTML.View where Wrapped: WHATWG.HTML.View {}
#endif
