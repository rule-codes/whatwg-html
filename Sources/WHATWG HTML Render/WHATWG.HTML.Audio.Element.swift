#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Audio.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .src(self.src)
                .controls(self.controls)
                .autoplay(self.autoplay)
                .loop(self.loop)
                .muted(self.muted)
                .crossorigin(self.crossorigin)
                .preload(self.preload)
                .controlsList(self.controlslist)
                .disableRemotePlayback(self.disableremoteplayback)
        }
    }
#endif
