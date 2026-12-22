#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ContentSpan.Element Tests` {
        @Test func `the span element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.ContentSpan.Element()
            let html = try String(element { "x" })
            #expect(html == "<span>x</span>")
        }
    }
#endif
