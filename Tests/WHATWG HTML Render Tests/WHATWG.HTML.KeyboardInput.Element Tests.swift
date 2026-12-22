#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.KeyboardInput.Element Tests` {
        @Test func `the kbd element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.KeyboardInput.Element()
            let html = try String(element { "x" })
            #expect(html == "<kbd>x</kbd>")
        }
    }
#endif
