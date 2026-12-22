#if Render
    import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension Renderer.Document.Empty: WHATWG.HTML.View {}
#endif
