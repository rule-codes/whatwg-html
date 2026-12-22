#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Ownership
    import Renderer
    import Renderer_Document
    import Testing
    import WHATWG_HTML

    @Suite struct `HTML.Document.Protocol Tests` {
        @Test func `rendering into a context writes the head before the body`() {
            let document = WHATWG.HTML.Document {
                tag("div") { "BODY" }
            } head: {
                tag("title") { "HEAD" }
            }
            let state = Ownership.Mutable(WHATWG.HTML.Context(.default))
            var context = Renderer.Document.Context.html(state: state)
            context.render(document)
            let html = String(decoding: state.value.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == "<title>HEAD</title><div>BODY</div>")
        }

        @Test func `styles of the head and of the body reach one stylesheet`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") { "BODY" }.inline(style: "color", "red")
            } head: {
                tag("title") { "HEAD" }.inline(style: "color", "blue")
            }
            let html = try String(document)
            #expect(
                html
                    == #"<!doctype html><html><head><title class="color-1">HEAD</title><style>.color-0{color:red}.color-1{color:blue}</style></head><body><div class="color-0">BODY</div></body></html>"#
            )
        }
    }
#endif
