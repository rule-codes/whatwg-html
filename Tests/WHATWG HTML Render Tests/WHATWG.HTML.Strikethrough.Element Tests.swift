#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Strikethrough.Element Tests` {
        @Test func `the s element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Strikethrough.Element()
            let html = try String(element { "x" })
            #expect(html == "<s>x</s>")
        }
    }
#endif
