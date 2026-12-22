#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Select.Element Tests` {
        @Test func `the select element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Select.Element(
                multiple: .init(),
                name: .init(value: "n"),
                required: .init(),
                size: 3,
                disabled: .init(),
                form: .init(value: "f"),
                autofocus: .init()
            )
            let html = try String(element { "x" })
            #expect(html == #"<select autofocus form="f" disabled size="3" required name="n" multiple>x</select>"#)
        }
    }
#endif
