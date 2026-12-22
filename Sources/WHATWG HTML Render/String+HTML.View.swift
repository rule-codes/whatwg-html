#if Render
    import Renderer
    import Renderer_Document
    public import WHATWG_HTML

    extension String: WHATWG.HTML.View, @retroactive Renderer.Document.View {
        public var body: WHATWG.HTML.Text {
            WHATWG.HTML.Text(self)
        }
    }
#endif
