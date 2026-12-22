#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ContentDivision.Element Tests` {
        @Test func `the div element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.ContentDivision.Element()
            let html = try String(element { "x" })
            #expect(html == "<div>x</div>")
        }
    }
#endif
