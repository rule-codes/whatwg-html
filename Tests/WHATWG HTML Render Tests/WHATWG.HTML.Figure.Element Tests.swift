#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Figure.Element Tests` {
        @Test func `the figure element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Figure.Element()
            let html = try String(element { "x" })
            #expect(html == "<figure>x</figure>")
        }
    }
#endif
