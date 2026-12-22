#if Render
    import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    #if !hasFeature(Embedded)
        extension Renderer.Document._Tuple: WHATWG.HTML.View where repeat each Content: WHATWG.HTML.View {}
    #endif
#endif
