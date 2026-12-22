#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.LineBreakOpportunity.Element+WHATWG.HTML.View Tests` {
        @Test func `the wbr element is one tag without content`() throws {
            let html = try String(WHATWG.HTML.LineBreakOpportunity.Element())
            #expect(html == "<wbr>")
        }
    }
#endif
