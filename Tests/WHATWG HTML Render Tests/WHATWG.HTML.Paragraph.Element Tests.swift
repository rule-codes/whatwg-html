#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Paragraph.Element Tests` {
        @Test func `the p element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Paragraph.Element()
            let html = try String(element { "x" })
            #expect(html == "<p>x</p>")
        }
    }
#endif
