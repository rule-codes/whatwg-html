#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Anchor.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .attributionSrc(self.attributionsrc)
                .download(self.download)
                .href(self.href)
                .hreflang(self.hreflang)
                .ping(self.ping)
                .referrerPolicy(self.referrerpolicy)
                .rel(self.rel)
                .target(self.target)
        }
    }
#endif
