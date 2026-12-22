#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Textarea.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View = { WHATWG.HTML.Empty() }
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .autocapitalize(self.autocapitalize)
                .autocomplete(self.autocomplete)
                .autocorrect(self.autocorrect)
                .autofocus(self.autofocus)
                .cols(self.cols)
                .dirname(self.dirname)
                .disabled(self.disabled)
                .form(self.form)
                .maxlength(self.maxlength)
                .minlength(self.minlength)
                .name(self.name)
                .placeholder(self.placeholder)
                .readonly(self.readonly)
                .required(self.required)
                .rows(self.rows)
                .spellcheck(self.spellcheck)
                .wrap(self.wrap)
        }
    }
#endif
