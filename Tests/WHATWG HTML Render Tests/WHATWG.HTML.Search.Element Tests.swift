#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Search.Element Tests` {
        @Test func `the search element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Search.Element()
            let html = try String(element { "x" })
            #expect(html == "<search>x</search>")
        }
    }
#endif
