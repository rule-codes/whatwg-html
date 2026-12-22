#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.TableColumn.Element {
        public func callAsFunction(
            @WHATWG.HTML.Builder _ content: () -> some WHATWG.HTML.View
        ) -> some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: Self.self) { content() }
                .span(self.span)
                .width(self.width)
        }
    }
#endif
