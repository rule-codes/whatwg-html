#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Emphasis.Element Tests` {
        @Test func `the em element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Emphasis.Element()
            let html = try String(element { "x" })
            #expect(html == "<em>x</em>")
        }
    }
#endif
