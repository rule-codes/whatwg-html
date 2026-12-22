#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Button.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .type(self.type)
                .disabled(self.disabled)
                .form(self.form)
                .name(self.name)
                .value(self.value)
                .autofocus(self.autofocus)
                .formAction(self.formaction)
                .formEncType(self.formenctype)
                .formMethod(self.formmethod)
                .formNovalidate(self.formnovalidate)
                .formTarget(self.formtarget)
                .popovertarget(self.popovertarget)
                .popovertargetaction(self.popovertargetaction)
        }
    }
#endif
