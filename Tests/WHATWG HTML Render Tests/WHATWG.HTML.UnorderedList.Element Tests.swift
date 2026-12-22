#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.UnorderedList.Element Tests` {
        @Test func `the ul element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.UnorderedList.Element()
            let html = try String(element { "x" })
            #expect(html == "<ul>x</ul>")
        }
    }
#endif
