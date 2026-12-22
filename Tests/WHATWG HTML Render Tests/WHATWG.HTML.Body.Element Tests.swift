#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Body.Element Tests` {
        @Test func `the body element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Body.Element()
            let html = try String(element { "x" })
            #expect(html == "<body>x</body>")
        }
    }
#endif
