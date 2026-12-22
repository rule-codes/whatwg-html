#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Variable.Element Tests` {
        @Test func `the var element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Variable.Element()
            let html = try String(element { "x" })
            #expect(html == "<var>x</var>")
        }
    }
#endif
