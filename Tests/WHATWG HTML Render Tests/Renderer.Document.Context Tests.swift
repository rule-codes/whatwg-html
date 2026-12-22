#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Ownership
    import Renderer_Document
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document.Context Tests` {
        @Test func `the context made for a state writes into that state`() {
            let state = Ownership.Mutable(WHATWG.HTML.Context(.default))
            var context = Renderer.Document.Context.html(state: state)
            context.render(tag("p") { "a<b" })
            let html = String(decoding: state.value.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == "<p>a&lt;b</p>")
        }
    }
#endif
