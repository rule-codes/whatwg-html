#if Render
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {

        // SAFETY: renderInto is a non-Sendable closure that captures only a WHATWG.HTML.View value and is called only by the render that owns this view
        public struct Erased: WHATWG.HTML.View, @unchecked Sendable {
            let renderInto: (inout Renderer.Document.Context) -> Void

            private init(renderInto: @escaping (inout Renderer.Document.Context) -> Void) {
                self.renderInto = renderInto
            }

            public init<T: WHATWG.HTML.View>(_ base: T) {
                if let erased = base as? WHATWG.HTML.Erased {
                    self = erased
                } else {
                    self.renderInto = { context in T._render(base, context: &context) }
                }
            }
        }
    }

    extension WHATWG.HTML.Erased {
        public typealias Body = Never
        public var body: Never { Self.unrendered }

        public static func _render(
            _ view: borrowing WHATWG.HTML.Erased,
            context: inout Renderer.Document.Context
        ) {
            view.renderInto(&context)
        }
    }

    extension WHATWG.HTML.Erased {

        public init<Content: WHATWG.HTML.View>(@WHATWG.HTML.Builder _ closure: () -> Content) {
            self.init(closure())
        }
    }
#endif
