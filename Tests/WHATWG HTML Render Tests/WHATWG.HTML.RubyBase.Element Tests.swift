#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.RubyBase.Element Tests` {
        @Test func `the rb element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.RubyBase.Element()
            let html = try String(element { "x" })
            #expect(html == "<rb>x</rb>")
        }
    }
#endif
