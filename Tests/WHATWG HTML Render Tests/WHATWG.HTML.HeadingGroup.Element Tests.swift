#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.HeadingGroup.Element Tests` {
        @Test func `the hgroup element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.HeadingGroup.Element()
            let html = try String(element { "x" })
            #expect(html == "<hgroup>x</hgroup>")
        }
    }
#endif
