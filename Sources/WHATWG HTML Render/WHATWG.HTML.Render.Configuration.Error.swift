#if Render
    import ASCII
    import Byte
    import Renderer
    public import WHATWG_HTML

    extension WHATWG.HTML.Render.Configuration {
        public struct Error: Swift.Error {

            public let message: String

            public init(message: String) {
                self.message = message
            }
        }
    }

    extension WHATWG.HTML.Render.Configuration.Error: Swift.Equatable {}
    extension WHATWG.HTML.Render.Configuration.Error: Swift.Hashable {}
#endif
