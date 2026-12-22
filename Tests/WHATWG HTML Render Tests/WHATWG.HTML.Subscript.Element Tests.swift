#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Subscript.Element Tests` {
        @Test func `the sub element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Subscript.Element()
            let html = try String(element { "x" })
            #expect(html == "<sub>x</sub>")
        }
    }
#endif
