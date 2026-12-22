#if Render
    import WHATWG_HTML

    @available(*, deprecated, message: "Use CSS for styling instead")
    extension WHATWG.HTML.Big.Element {
        public func callAsFunction<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Tag.Element<Content> {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
        }
    }
#endif
