#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.RubyParenthesis.Element Tests` {
        @Test func `the rp element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.RubyParenthesis.Element()
            let html = try String(element { "x" })
            #expect(html == "<rp>x</rp>")
        }
    }
#endif
