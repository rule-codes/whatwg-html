#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.UnarticulatedAnnotation.Element {
        public func callAsFunction<Content: WHATWG.HTML.View>(
            @WHATWG.HTML.Builder _ content: () -> Content
        ) -> WHATWG.HTML.Tag.Element<Content> {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
        }
    }
#endif
