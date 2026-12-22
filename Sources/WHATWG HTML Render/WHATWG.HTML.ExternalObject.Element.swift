#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.ExternalObject.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .data(self.data)
                .type(self.type)
                .form(self.form)
                .name(self.name)
                .height(self.height)
                .width(self.width)
                .usemap(self.usemap)
        }
    }
#endif
