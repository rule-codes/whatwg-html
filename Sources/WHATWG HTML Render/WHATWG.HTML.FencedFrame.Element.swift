#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.FencedFrame.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .allow(self.allow)
                .height(self.height)
                .width(self.width)
        }
    }
#endif
