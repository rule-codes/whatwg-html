#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.H4.Element Tests` {
        @Test func `the h4 element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.H4.Element()
            let html = try String(element { "x" })
            #expect(html == "<h4>x</h4>")
        }
    }
#endif
