#if Render
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Document<Body: WHATWG.HTML.View, Head: WHATWG.HTML.View> {
            public let head: Head
            public let body: Body

            public init(
                @WHATWG.HTML.Builder body: () -> Body,
                @WHATWG.HTML.Builder head: () -> Head = { WHATWG.HTML.Empty() }
            ) {
                self.body = body()
                self.head = head()
            }
        }
    }

    extension WHATWG.HTML.Document: WHATWG.HTML.__DocumentProtocol {
        @_implements(Renderer.Document.View,Body)
        public typealias _RenderingBody = Body
    }

    extension WHATWG.HTML.Document {

        public init(
            @WHATWG.HTML.Builder head: () -> Head,
            @WHATWG.HTML.Builder body: () -> Body
        ) {
            self.body = body()
            self.head = head()
        }
    }

    extension WHATWG.HTML.Document: Sendable where Body: Sendable, Head: Sendable {}

    extension WHATWG.HTML.Document {
        public typealias `Protocol` = WHATWG.HTML.__DocumentProtocol
    }
#endif
