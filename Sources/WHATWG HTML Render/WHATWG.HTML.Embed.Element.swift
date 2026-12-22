#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Embed.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .src(self.src)
                .type(self.type)
                .height(self.height)
                .width(self.width)
        }
    }
#endif
