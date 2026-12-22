#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.RubyText.Element Tests` {
        @Test func `the rt element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.RubyText.Element()
            let html = try String(element { "x" })
            #expect(html == "<rt>x</rt>")
        }
    }
#endif
