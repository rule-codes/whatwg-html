#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.FigureCaption.Element Tests` {
        @Test func `the figcaption element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.FigureCaption.Element()
            let html = try String(element { "x" })
            #expect(html == "<figcaption>x</figcaption>")
        }
    }
#endif
