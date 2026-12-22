#if Render
    import WHATWG_HTML

    @available(*, deprecated, message: "Use CSS property 'white-space: nowrap' instead.")
    extension WHATWG.HTML.NoBr.Element {
        public func callAsFunction<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Tag.Element<Content> {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
        }
    }
#endif
