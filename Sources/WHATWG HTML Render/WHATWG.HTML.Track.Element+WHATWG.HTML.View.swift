#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Track.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
                .default(self.default)
                .kind(self.kind)
                .label(self.label)
                .src(self.src)
                .srcLang(self.srclang)
        }
    }
#endif
