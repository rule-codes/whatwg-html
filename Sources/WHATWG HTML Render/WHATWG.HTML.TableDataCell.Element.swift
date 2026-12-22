#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.TableDataCell.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .colspan(self.colspan)
                .headers(self.headers)
                .rowspan(self.rowspan)
        }
    }
#endif
