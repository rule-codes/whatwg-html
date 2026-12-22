#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.PreformattedText.Element Tests` {
        @Test func `the pre element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.PreformattedText.Element()
            let html = try String(element { "x" })
            #expect(html == "<pre>x</pre>")
        }
    }
#endif
