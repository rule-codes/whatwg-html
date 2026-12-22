#if Render
    import WHATWG_HTML

    @available(*, deprecated, message: "The <noembed> element is deprecated. Modern browsers support <embed>.")
    extension WHATWG.HTML.EmbedFallback.Element {
        public func callAsFunction<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Tag.Element<Content> {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
        }
    }
#endif
