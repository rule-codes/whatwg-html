#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Footer.Element Tests` {
        @Test func `the footer element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Footer.Element()
            let html = try String(element { "x" })
            #expect(html == "<footer>x</footer>")
        }
    }
#endif
