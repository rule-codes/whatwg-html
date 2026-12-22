#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.H6.Element Tests` {
        @Test func `the h6 element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.H6.Element()
            let html = try String(element { "x" })
            #expect(html == "<h6>x</h6>")
        }
    }
#endif
