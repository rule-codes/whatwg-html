#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.OptionGroup.Element Tests` {
        @Test func `the optgroup element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.OptionGroup.Element(
                disabled: .init(),
                label: .init(value: "l")
            )
            let html = try String(element { "x" })
            #expect(html == #"<optgroup label="l" disabled>x</optgroup>"#)
        }
    }
#endif
