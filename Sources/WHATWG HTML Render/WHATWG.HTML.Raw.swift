#if Render
    import ASCII
    public import Byte
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Raw: WHATWG.HTML.View, Sendable {

            public let bytes: [Byte]

            public init(_ string: String) {
                self.bytes = [Byte](utf8: string)
            }

            public init(_ bytes: [Byte]) {
                self.bytes = bytes
            }
        }
    }

    extension WHATWG.HTML.Raw {
        public typealias Body = Never
        public var body: Never { Self.unrendered }

        public static func _render(
            _ view: borrowing Self,
            context: inout Renderer.Document.Context
        ) {
            context.write(raw: view.bytes)
        }
    }

    extension WHATWG.HTML.Raw: Swift.Equatable {}
    extension WHATWG.HTML.Raw: Swift.Hashable {}
#endif
