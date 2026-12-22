#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Abbreviation.Element Tests` {
        @Test func `the abbr element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Abbreviation.Element()
            let html = try String(element { "x" })
            #expect(html == "<abbr>x</abbr>")
        }
    }
#endif
