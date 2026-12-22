#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Style.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .media(media)
                .blocking(blocking)
                .nonce(nonce)
                .title(title)
        }
    }
#endif
