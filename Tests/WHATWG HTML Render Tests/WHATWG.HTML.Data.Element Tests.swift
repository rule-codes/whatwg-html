#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Data.Element Tests` {
        @Test func `the data element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Data.Element(
                value: "7"
            )
            let html = try String(element { "x" })
            #expect(html == #"<data value="7">x</data>"#)
        }
    }
#endif
