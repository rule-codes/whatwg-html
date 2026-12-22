#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.DescriptionList.Element Tests` {
        @Test func `the dl element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.DescriptionList.Element()
            let html = try String(element { "x" })
            #expect(html == "<dl>x</dl>")
        }
    }
#endif
