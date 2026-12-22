#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.NavigationSection.Element Tests` {
        @Test func `the nav element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.NavigationSection.Element()
            let html = try String(element { "x" })
            #expect(html == "<nav>x</nav>")
        }
    }
#endif
