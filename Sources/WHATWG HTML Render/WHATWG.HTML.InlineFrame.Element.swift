#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.InlineFrame.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .src(self.src)
                .attribute("srcdoc", self.srcdoc)
                .name(self.name)
                .attribute("sandbox", self.sandbox)
                .allowfullscreen(self.allowfullscreen)
                .allow(self.allow)
                .width(self.width)
                .height(self.height)
                .loading(self.loading)
                .referrerPolicy(self.referrerpolicy)
        }
    }
#endif
