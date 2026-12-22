#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Option.Element+WHATWG.HTML.View Tests` {
        @Test func `the option element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Option.Element(
                disabled: .init(),
                label: .init(value: "l"),
                selected: .init(),
                value: "v"
            )
            let html = try String(element { "x" })
            #expect(html == #"<option value="v" selected label="l" disabled>x</option>"#)
        }
    }
#endif
