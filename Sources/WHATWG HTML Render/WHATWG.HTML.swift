#if Render
    public import Byte
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {
        public typealias ForEach = Renderer.Document.ForEach
    }

    extension WHATWG.HTML {
        public typealias Builder = Renderer.Document.Builder
    }

    extension WHATWG.HTML {

        public typealias Empty = Renderer.Document.Empty
    }

    extension WHATWG.HTML {
        public typealias Group = Renderer.Document.Group
    }

    extension WHATWG.HTML {

        public static let doubleQuotationMark: [Byte] = [
            .ascii.ampersand,
            .ascii.q,
            .ascii.u,
            .ascii.o,
            .ascii.t,
            .ascii.semicolon,
        ]

        public static let apostrophe: [Byte] = [
            .ascii.ampersand,
            .ascii.numberSign,
            .ascii.3,
            .ascii.9,
            .ascii.semicolon,
        ]

        public static let ampersand: [Byte] = [
            .ascii.ampersand,
            .ascii.a,
            .ascii.m,
            .ascii.p,
            .ascii.semicolon,
        ]

        public static let lt: [Byte] = [
            .ascii.ampersand,
            .ascii.l,
            .ascii.t,
            .ascii.semicolon,
        ]

        public static let gt: [Byte] = [
            .ascii.ampersand,
            .ascii.g,
            .ascii.t,
            .ascii.semicolon,
        ]
    }
#endif
