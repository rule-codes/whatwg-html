#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Cite.Element Tests` {
        @Test func `the cite element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Cite.Element()
            let html = try String(element { "x" })
            #expect(html == "<cite>x</cite>")
        }
    }
#endif
