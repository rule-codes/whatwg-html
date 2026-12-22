#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Center.Element Tests` {
        @Test func `the center element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Center.Element()
            let html = try String(element { "x" })
            #expect(html == "<center>x</center>")
        }
    }
#endif
