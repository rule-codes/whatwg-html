#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.BR.Element+WHATWG.HTML.View Tests` {
        @Test func `the br element is one tag without content`() throws {
            let html = try String(WHATWG.HTML.BR.Element())
            #expect(html == "<br>")
        }
    }
#endif
