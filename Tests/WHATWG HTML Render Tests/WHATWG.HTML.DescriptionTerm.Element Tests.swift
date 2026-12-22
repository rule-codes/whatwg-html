#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.DescriptionTerm.Element Tests` {
        @Test func `the dt element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.DescriptionTerm.Element()
            let html = try String(element { "x" })
            #expect(html == "<dt>x</dt>")
        }
    }
#endif
