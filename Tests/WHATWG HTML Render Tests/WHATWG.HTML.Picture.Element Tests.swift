#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Picture.Element Tests` {
        @Test func `the picture element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Picture.Element()
            let html = try String(element { "x" })
            #expect(html == "<picture>x</picture>")
        }
    }
#endif
