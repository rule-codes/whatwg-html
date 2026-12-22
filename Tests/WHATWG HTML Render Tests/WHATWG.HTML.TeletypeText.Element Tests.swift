#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TeletypeText.Element Tests` {
        @Test func `the tt element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.TeletypeText.Element()
            let html = try String(element { "x" })
            #expect(html == "<tt>x</tt>")
        }
    }
#endif
