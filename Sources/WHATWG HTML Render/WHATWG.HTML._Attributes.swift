#if Render
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {
        public struct _Attributes<Content: WHATWG.HTML.View>: WHATWG.HTML.View {
            public let content: Content

            public var attributes: WHATWG.HTML.Context.Attributes

            public init(content: Content, attributes: WHATWG.HTML.Context.Attributes) {
                self.content = content
                self.attributes = attributes
            }
        }
    }

    extension WHATWG.HTML._Attributes {
        public func attribute(_ name: String, _ value: String? = "") -> WHATWG.HTML._Attributes<Content> {
            var copy = self
            copy.attributes[name] = value
            return copy
        }

        public typealias Body = Never
        public var body: Never { Self.unrendered }

        public static func _render(
            _ view: borrowing Self,
            context: inout Renderer.Document.Context
        ) {
            context.open(push: .attributes, pop: .attributes)
            view.attributes.forEach { key, value in
                context.set(attribute: key, value)
            }
            Content._render(view.content, context: &context)
        }
    }

    extension WHATWG.HTML._Attributes: Sendable where Content: Sendable {}

    extension WHATWG.HTML._Attributes {
        package func attribute(
            _ name: String,
            _ value: (some CustomStringConvertible)? = ""
        ) -> WHATWG.HTML._Attributes<Content> {
            self.attribute(name, value?.description)
        }
    }
#endif
