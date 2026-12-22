#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Details.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .open(self.open)
                .name(self.name)
        }
    }
#endif
