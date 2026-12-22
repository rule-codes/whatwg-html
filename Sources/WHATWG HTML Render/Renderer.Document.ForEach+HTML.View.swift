#if Render
    import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension Renderer.Document.ForEach: WHATWG.HTML.View where Content: WHATWG.HTML.View {}
#endif
