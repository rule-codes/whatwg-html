#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Small.Element Tests` {
        @Test func `the small element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Small.Element()
            let html = try String(element { "x" })
            #expect(html == "<small>x</small>")
        }
    }
#endif
