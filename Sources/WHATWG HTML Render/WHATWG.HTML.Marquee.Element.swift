#if Render
    import WHATWG_HTML

    @available(*, deprecated, message: "Use CSS animations instead.")
    extension WHATWG.HTML.Marquee.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .behavior(self.behavior)

                .attribute("bgcolor", self.bgcolor)
                .direction(self.direction)
                .height(self.height)
                .attribute("hspace", self.hspace)
                .loop(self.loop)
                .attribute("scrollamount", self.scrollamount)
                .attribute("scrolldelay", self.scrolldelay)
                .attribute(boolean: self.truespeed)
                .attribute("vspace", self.vspace)
                .width(self.width)
        }
    }
#endif
