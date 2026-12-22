#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Main.Element Tests` {
        @Test func `the main element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Main.Element()
            let html = try String(element { "x" })
            #expect(html == "<main>x</main>")
        }
    }
#endif
