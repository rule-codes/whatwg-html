#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.WebComponentSlot.Element Tests` {
        @Test func `the slot element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.WebComponentSlot.Element(
                name: .init(value: "n")
            )
            let html = try String(element { "x" })
            #expect(html == #"<slot name="n">x</slot>"#)
        }
    }
#endif
