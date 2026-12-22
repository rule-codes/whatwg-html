#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Option.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self)
                .disabled(self.disabled)
                .label(self.label)
                .selected(self.selected)
                .value(self.value)
        }

        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .disabled(self.disabled)
                .label(self.label)
                .selected(self.selected)
                .value(self.value)
        }
    }
#endif
