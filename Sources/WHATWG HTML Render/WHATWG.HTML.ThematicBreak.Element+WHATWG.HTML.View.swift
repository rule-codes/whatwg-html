#if Render
    import WHATWG_HTML

    extension WHATWG.HTML.ThematicBreak.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: WHATWG.HTML.Tag.Element<WHATWG.HTML.Empty> {
            WHATWG.HTML.Tag.Element(for: Self.self) { WHATWG.HTML.Empty() }
        }
    }
#endif
