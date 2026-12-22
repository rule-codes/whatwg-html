#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Source.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
                .type(self.type)
                .src(self.src)
                .srcset(self.srcset)
                .sizes(self.sizes)
                .media(self.media)
                .height(self.height)
                .width(self.width)
        }
    }
#endif
