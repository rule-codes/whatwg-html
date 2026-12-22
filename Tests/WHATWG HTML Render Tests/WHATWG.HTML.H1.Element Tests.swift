#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.H1.Element Tests` {
        @Test func `the h1 element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.H1.Element()
            let html = try String(element { "x" })
            #expect(html == "<h1>x</h1>")
        }
    }
#endif
