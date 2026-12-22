#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.IdiomaticText.Element Tests` {
        @Test func `the i element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.IdiomaticText.Element()
            let html = try String(element { "x" })
            #expect(html == "<i>x</i>")
        }
    }
#endif
