#if Render
    import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension Renderer.Document.Conditional: WHATWG.HTML.View where First: WHATWG.HTML.View, Second: WHATWG.HTML.View {}
#endif
