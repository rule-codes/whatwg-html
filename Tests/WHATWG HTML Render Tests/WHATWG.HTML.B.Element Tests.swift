#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.B.Element Tests` {
        @Test func `the b element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.B.Element()
            let html = try String(element { "x" })
            #expect(html == "<b>x</b>")
        }
    }
#endif
