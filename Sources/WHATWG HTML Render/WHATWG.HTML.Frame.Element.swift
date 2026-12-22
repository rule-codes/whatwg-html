#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Frame.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .src(self.src)
                .name(self.name)
                .noResize(self.noresize)
                .scrolling(self.scrolling)
                .marginHeight(self.marginheight)
                .marginWidth(self.marginwidth)
                .frameBorder(self.frameborder)
        }
    }
#endif
