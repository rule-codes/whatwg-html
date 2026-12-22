#if Render
    import ASCII
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Text: WHATWG.HTML.View, Sendable {

            public let text: String

            public init(_ text: String) {
                self.text = text
            }
        }
    }

    extension WHATWG.HTML.Text {
        public typealias Body = Never
        public var body: Never { Self.unrendered }

        public static func _render(
            _ view: borrowing Self,
            context: inout Renderer.Document.Context
        ) {
            context.text(view.text)
        }

        public static func + (lhs: Self, rhs: Self) -> Self {
            WHATWG.HTML.Text(lhs.text + rhs.text)
        }
    }

    extension WHATWG.HTML.Text: ExpressibleByStringLiteral {
        public init(stringLiteral value: String) {
            self.init(value)
        }
    }

    extension WHATWG.HTML.Text: ExpressibleByStringInterpolation {}

    extension WHATWG.HTML.Text: Swift.Equatable {}
    extension WHATWG.HTML.Text: Swift.Hashable {}
#endif
