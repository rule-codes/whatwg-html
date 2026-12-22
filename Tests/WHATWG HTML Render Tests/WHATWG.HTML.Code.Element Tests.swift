#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Code.Element Tests` {
        @Test func `the code element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Code.Element()
            let html = try String(element { "x" })
            #expect(html == "<code>x</code>")
        }
    }
#endif
