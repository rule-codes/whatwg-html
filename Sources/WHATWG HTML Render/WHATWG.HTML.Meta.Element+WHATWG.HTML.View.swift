#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Meta.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
                .charset(self.charset)
                .content(self.content)
                .httpEquiv(self.httpEquiv)
                .media(self.media)
                .name(self.name)
                .property(self.property)
        }
    }
#endif
