#if Render
    import Buffer
    import Buffer_Linear
    import Buffer_Sharing
    public import Byte
    import Dictionary_Ordered
    import Hash_Table
    import Hash_Table_Indexed
    import Memory
    import Ownership
    import Renderer
    import Renderer_Document
    import Storage
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public protocol __DocumentProtocol: WHATWG.HTML.View {
            associatedtype Head: WHATWG.HTML.View

            @WHATWG.HTML.Builder
            var head: Head { get }
        }
    }

    extension WHATWG.HTML.__DocumentProtocol {

        public static func _render(
            _ html: borrowing Self,
            context: inout Renderer.Document.Context
        ) {
            context.render(html.head)
            context.render(html.body)
        }

        public static func _renderHTMLDocument(
            _ html: borrowing Self,
            context: inout WHATWG.HTML.Context
        ) {
            let configuration = context.configuration
            let indent = configuration.indentation

            let bodyState = Ownership.Mutable(WHATWG.HTML.Context(configuration))
            bodyState.value.currentIndentation = indent + indent
            var bodyRenderCtx = Renderer.Document.Context.html(state: bodyState)
            bodyRenderCtx.render(html.body)
            let bodyBytes = bodyState.value.bytes

            let newline = configuration.newline

            let contentIndent = indent + indent

            context.bytes.append(contentsOf: [Byte].html.tag.doctype)

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: [Byte].html.tag.open)

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.open("head"))

            bodyState.value.bytes = ContiguousArray<Byte>()
            bodyState.value.currentIndentation = indent + indent
            var headRenderCtx = Renderer.Document.Context.html(state: bodyState)
            headRenderCtx.render(html.head)
            let headBytes = bodyState.value.bytes
            if headBytes.starts(with: contentIndent) {
                context.bytes.append(contentsOf: newline)
            }
            context.bytes.append(contentsOf: headBytes)
            bodyState.value.registered?.forEach { key, value in
                context.styles[key] = value
            }

            let styleContentIndent = indent + indent + indent
            let stylesheetBytes = bodyState.value.stylesheet(baseIndentation: styleContentIndent)
            if let styles = bodyState.value.registered, !styles.isEmpty {
                context.bytes.append(contentsOf: newline)
                context.bytes.append(contentsOf: indent)
                context.bytes.append(contentsOf: indent)
                context.bytes.append(contentsOf: [Byte].html.tag.open("style"))
                context.bytes.append(contentsOf: stylesheetBytes)
                context.bytes.append(contentsOf: newline)
                context.bytes.append(contentsOf: indent)
                context.bytes.append(contentsOf: indent)
                context.bytes.append(contentsOf: [Byte].html.tag.close("style"))
            }

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.close("head"))

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.open("body"))

            if bodyBytes.starts(with: contentIndent) {
                context.bytes.append(contentsOf: newline)
            }
            context.bytes.append(contentsOf: bodyBytes)

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: indent)
            context.bytes.append(contentsOf: [Byte].html.tag.close("body"))

            context.bytes.append(contentsOf: newline)
            context.bytes.append(contentsOf: [Byte].html.tag.close)
        }
    }

    extension WHATWG.HTML.__DocumentProtocol {

        @inlinable
        public func bytes(
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async -> [Byte] {
            await [Byte](self, configuration: configuration)
        }

        @inlinable
        public func string(
            configuration: WHATWG.HTML.Render.Configuration? = nil
        ) async -> String {
            await String(self, configuration: configuration)
        }
    }
#endif
