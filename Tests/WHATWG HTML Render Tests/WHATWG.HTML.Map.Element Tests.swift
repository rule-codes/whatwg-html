#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Map.Element Tests` {
        @Test func `the map element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Map.Element(
                name: .init(value: "m")
            )
            let html = try String(element { "x" })
            #expect(html == #"<map name="m">x</map>"#)
        }
    }
#endif
