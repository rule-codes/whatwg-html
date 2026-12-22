#if Render
    import Byte
    import WHATWG_HTML_Render
    import Renderer_Document
    import Testing
    import WHATWG_HTML

    @Suite struct `Never+HTML.View Tests` {
        @Test func `a view with no body renders through its own render`() throws {
            let html = try String(Custom())
            #expect(html == "Custom")
        }
    }

    private struct Custom: WHATWG.HTML.View {
        var body: Never { fatalError("body is never read") }

        static func _render(_ view: borrowing Self, context: inout Renderer.Document.Context) {
            context.write(raw: [Byte](utf8: "Custom"))
        }
    }
#endif
