#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.OptionGroup.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .disabled(self.disabled)
                .label(self.label)
        }
    }
#endif
