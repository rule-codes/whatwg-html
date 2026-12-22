#if Render
    import WHATWG_HTML_Render
    import Ownership
    import Renderer
    import Renderer_Document
    import Testing

    @Suite
    struct `HTML.__DocumentProtocol._render Tests` {

        @Test
        func `_render emits head children before body children`() {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("BODY_MARKER")
                }
            } head: {
                tag("title") {
                    WHATWG.HTML.Text("HEAD_MARKER")
                }
            }

            let state = Ownership.Mutable(WHATWG.HTML.Context(.default))
            var renderCtx = Renderer.Document.Context.html(state: state)
            renderCtx.render(document)

            let output = String(decoding: state.value.bytes, as: UTF8.self)

            #expect(output.contains("HEAD_MARKER"), "head children must render through _render")
            #expect(output.contains("BODY_MARKER"), "body children must render through _render")

            if let headIdx = output.firstRange(of: "HEAD_MARKER")?.lowerBound,
                let bodyIdx = output.firstRange(of: "BODY_MARKER")?.lowerBound
            {
                #expect(headIdx < bodyIdx, "head must render before body in document order")
            }
        }
    }

    extension `HTML.__DocumentProtocol._render Tests` {

        @Test
        func `styles registered while rendering the head are written to the stylesheet`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("BODY_MARKER")
                }
                .inline(style: "color", "red")
            } head: {
                tag("title") {
                    WHATWG.HTML.Text("HEAD_MARKER")
                }
                .inline(style: "color", "blue")
            }

            let rendered = try String(document)

            #expect(rendered.contains("color:red"), "\(rendered)")
            #expect(rendered.contains("color:blue"), "\(rendered)")
            #expect(rendered.contains("color-0"), "\(rendered)")
            #expect(rendered.contains("color-1"), "\(rendered)")
        }
    }
#endif
