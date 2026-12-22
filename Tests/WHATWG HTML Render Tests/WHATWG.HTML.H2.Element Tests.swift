#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.H2.Element Tests` {
        @Test func `the h2 element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.H2.Element()
            let html = try String(element { "x" })
            #expect(html == "<h2>x</h2>")
        }
    }
#endif
