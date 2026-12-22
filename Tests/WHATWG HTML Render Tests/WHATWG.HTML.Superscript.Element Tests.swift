#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Superscript.Element Tests` {
        @Test func `the sup element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Superscript.Element()
            let html = try String(element { "x" })
            #expect(html == "<sup>x</sup>")
        }
    }
#endif
