#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ListItem.Element Tests` {
        @Test func `the li element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.ListItem.Element(
                value: .init(3)
            )
            let html = try String(element { "x" })
            #expect(html == #"<li value="3">x</li>"#)
        }
    }
#endif
