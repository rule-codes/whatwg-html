#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Menu.Element Tests` {
        @Test func `the menu element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Menu.Element()
            let html = try String(element { "x" })
            #expect(html == "<menu>x</menu>")
        }
    }
#endif
