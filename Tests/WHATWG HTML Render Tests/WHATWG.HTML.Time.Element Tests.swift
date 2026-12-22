#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Time.Element Tests` {
        @Test func `the time element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Time.Element(
                datetime: .init(value: "2026-01-02")
            )
            let html = try String(element { "x" })
            #expect(html == #"<time datetime="2026-01-02">x</time>"#)
        }
    }
#endif
