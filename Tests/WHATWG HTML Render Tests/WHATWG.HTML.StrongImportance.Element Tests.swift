#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.StrongImportance.Element Tests` {
        @Test func `the strong element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.StrongImportance.Element()
            let html = try String(element { "x" })
            #expect(html == "<strong>x</strong>")
        }
    }
#endif
