#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Legend.Element Tests` {
        @Test func `the legend element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Legend.Element()
            let html = try String(element { "x" })
            #expect(html == "<legend>x</legend>")
        }
    }
#endif
