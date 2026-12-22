#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Header.Element Tests` {
        @Test func `the header element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Header.Element()
            let html = try String(element { "x" })
            #expect(html == "<header>x</header>")
        }
    }
#endif
