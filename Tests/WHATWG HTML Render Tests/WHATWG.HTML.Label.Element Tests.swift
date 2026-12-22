#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Label.Element Tests` {
        @Test func `the label element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Label.Element(
                for: .init(value: "name")
            )
            let html = try String(element { "x" })
            #expect(html == #"<label for="name">x</label>"#)
        }
    }
#endif
