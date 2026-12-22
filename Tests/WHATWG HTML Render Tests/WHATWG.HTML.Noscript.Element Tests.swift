#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Noscript.Element Tests` {
        @Test func `the noscript element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Noscript.Element()
            let html = try String(element { "x" })
            #expect(html == "<noscript>x</noscript>")
        }
    }
#endif
