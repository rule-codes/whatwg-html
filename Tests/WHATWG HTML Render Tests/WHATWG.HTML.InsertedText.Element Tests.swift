#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.InsertedText.Element Tests` {
        @Test func `the ins element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.InsertedText.Element(
                cite: .init(value: "/s"),
                datetime: .init(value: "2026-01-02")
            )
            let html = try String(element { "x" })
            #expect(html == #"<ins datetime="2026-01-02" cite="/s">x</ins>"#)
        }
    }
#endif
