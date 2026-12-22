#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Caption.Element Tests` {
        @Test func `the caption element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Caption.Element()
            let html = try String(element { "x" })
            #expect(html == "<caption>x</caption>")
        }
    }
#endif
