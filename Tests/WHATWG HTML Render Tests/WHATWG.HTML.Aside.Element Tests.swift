#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Aside.Element Tests` {
        @Test func `the aside element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Aside.Element()
            let html = try String(element { "x" })
            #expect(html == "<aside>x</aside>")
        }
    }
#endif
