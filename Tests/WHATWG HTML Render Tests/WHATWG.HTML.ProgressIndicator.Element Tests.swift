#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ProgressIndicator.Element Tests` {
        @Test func `the progress element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.ProgressIndicator.Element(
                maximum: 10,
                value: .init(3)
            )
            let html = try String(element { "x" })
            #expect(html == #"<progress value="3.0" max="10">x</progress>"#)
        }
    }
#endif
