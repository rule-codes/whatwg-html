#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.DisclosureSummary.Element Tests` {
        @Test func `the summary element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.DisclosureSummary.Element()
            let html = try String(element { "x" })
            #expect(html == "<summary>x</summary>")
        }
    }
#endif
