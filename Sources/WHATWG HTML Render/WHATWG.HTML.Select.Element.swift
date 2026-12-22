#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Select.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .multiple(self.multiple)
                .name(self.name)
                .required(self.required)
                .size(self.size)
                .disabled(self.disabled)
                .form(self.form)
                .autofocus(self.autofocus)
        }
    }
#endif
