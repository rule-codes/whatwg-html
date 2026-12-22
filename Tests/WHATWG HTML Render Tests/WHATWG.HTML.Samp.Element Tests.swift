#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Samp.Element Tests` {
        @Test func `the samp element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Samp.Element()
            let html = try String(element { "x" })
            #expect(html == "<samp>x</samp>")
        }
    }
#endif
