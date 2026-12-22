#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Title.Element Tests` {
        @Test func `the title element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Title.Element()
            let html = try String(element { "x" })
            #expect(html == "<title>x</title>")
        }
    }
#endif
