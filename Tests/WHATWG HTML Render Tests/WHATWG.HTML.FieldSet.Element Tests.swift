#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.FieldSet.Element Tests` {
        @Test func `the fieldset element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.FieldSet.Element(
                disabled: .init(),
                form: .init(value: "f"),
                name: .init(value: "n")
            )
            let html = try String(element { "x" })
            #expect(html == #"<fieldset name="n" form="f" disabled>x</fieldset>"#)
        }
    }
#endif
