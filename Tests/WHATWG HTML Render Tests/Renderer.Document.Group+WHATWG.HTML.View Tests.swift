#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document.Group+WHATWG.HTML.View Tests` {
        @Test func `a group writes its content with nothing around it`() throws {
            let html = try String(
                tag("div") {
                    WHATWG.HTML.Group {
                        WHATWG.HTML.Group { tag("p") { "1" } }
                        tag("p") { "2" }
                    }
                }
            )
            #expect(html == "<div><p>1</p><p>2</p></div>")
        }

        @Test func `an empty group writes nothing`() throws {
            let html = try String(WHATWG.HTML.Group { WHATWG.HTML.Empty() })
            #expect(html.isEmpty)
        }
    }
#endif
