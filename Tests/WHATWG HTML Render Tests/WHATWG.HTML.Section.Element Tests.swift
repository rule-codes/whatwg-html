#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Section.Element Tests` {
        @Test func `the section element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Section.Element()
            let html = try String(element { "x" })
            #expect(html == "<section>x</section>")
        }
    }
#endif
