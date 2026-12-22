#if Render
    import Byte
    import Renderer
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Doctype: WHATWG.HTML.View {

            public init() {}
        }
    }

    extension WHATWG.HTML.Doctype {

        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Raw([Byte].html.tag.doctype)
        }
    }

    extension WHATWG.HTML.Doctype: Swift.Sendable {}
    extension WHATWG.HTML.Doctype: Swift.Equatable {}
    extension WHATWG.HTML.Doctype: Swift.Hashable {}
#endif
