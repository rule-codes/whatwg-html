#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.DescriptionDetails.Element Tests` {
        @Test func `the dd element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.DescriptionDetails.Element()
            let html = try String(element { "x" })
            #expect(html == "<dd>x</dd>")
        }
    }
#endif
