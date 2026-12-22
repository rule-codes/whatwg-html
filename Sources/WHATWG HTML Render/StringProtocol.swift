#if Render
    import Byte
    import Renderer
    public import WHATWG_HTML

    extension StringProtocol {

        public init(
            _ html: some WHATWG.HTML.View,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) throws(WHATWG.HTML.Render.Configuration.Error) {
            let bytes = ContiguousArray<Byte>(html, configuration: configuration)
            self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
        }
    }

    extension StringProtocol {

        @inlinable
        public init<T: WHATWG.HTML.View>(
            _ view: T,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async {
            let bytes = await ContiguousArray<Byte>(view, configuration: configuration)
            self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
        }
    }

    extension StringProtocol {

        public init(
            _ document: some WHATWG.HTML.Document.`Protocol`,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) throws(WHATWG.HTML.Render.Configuration.Error) {
            let bytes = ContiguousArray<Byte>(document, configuration: configuration)
            self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
        }
    }

    extension StringProtocol {

        @inlinable
        public init<T: WHATWG.HTML.Document.`Protocol`>(
            _ document: T,
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async {
            let bytes = await ContiguousArray<Byte>(document, configuration: configuration)
            self = Self(decoding: bytes.lazy.map({ $0.bitPattern }), as: UTF8.self)
        }
    }
#endif
