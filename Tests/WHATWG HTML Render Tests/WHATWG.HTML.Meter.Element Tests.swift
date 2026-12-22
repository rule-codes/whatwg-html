#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Meter.Element Tests` {
        @Test func `the meter element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Meter.Element(
                value: .init(0.5),
                minimum: 0,
                maximum: 1,
                low: 0.25,
                high: 0.75,
                optimum: 0.5,
                form: .init(value: "f")
            )
            let html = try String(element { "x" })
            #expect(html == #"<meter form="f" optimum="0.5" high="0.75" low="0.25" max="1" min="0" value="0.5">x</meter>"#)
        }
    }
#endif
