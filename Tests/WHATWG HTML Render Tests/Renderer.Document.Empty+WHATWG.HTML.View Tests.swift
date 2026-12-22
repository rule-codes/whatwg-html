#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document.Empty+WHATWG.HTML.View Tests` {
        @Test func `the empty view writes nothing, also with attributes`() throws {
            let html = try String(WHATWG.HTML.Empty().attribute("class", "c"))
            #expect(html.isEmpty)
        }

        @Test func `an element of empty content writes both tags`() throws {
            let html = try String(
                tag("div") {
                    tag("span") { WHATWG.HTML.Empty() }
                }
            )
            #expect(html == "<div><span></span></div>")
        }
    }
#endif
