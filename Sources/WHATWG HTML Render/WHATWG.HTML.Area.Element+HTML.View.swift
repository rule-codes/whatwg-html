#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Area.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }

                .attribute("shape", self.shape?.label)
                .attribute("coords", self.coords)
                .alt(self.alt)
                .href(self.href)
                .download(download)
                .ping(ping)
                .referrerPolicy(referrerpolicy)
                .rel(rel)
                .target(target)
        }
    }
#endif
