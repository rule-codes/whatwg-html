#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.Video.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .src(self.src)
                .controls(self.controls)
                .autoplay(self.autoplay)
                .poster(self.poster)
                .loop(self.loop)
                .muted(self.muted)
                .width(self.width)
                .height(self.height)
                .preload(self.preload)
                .playsinline(self.playsinline)
                .crossorigin(self.crossorigin)
                .controlsList(self.controlslist)
                .disablePictureInPicture(self.disablepictureinpicture)
                .disableRemotePlayback(self.disableremoteplayback)
        }
    }
#endif
