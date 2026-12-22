#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.DataList.Element Tests` {
        @Test func `the datalist element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.DataList.Element()
            let html = try String(element { "x" })
            #expect(html == "<datalist>x</datalist>")
        }
    }
#endif
