#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Del.Element Tests` {
        @Test func `the del element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Del.Element(
                cite: .init(value: "/s"),
                datetime: .init(value: "2026-01-02")
            )
            let html = try String(element { "x" })
            #expect(html == #"<del datetime="2026-01-02" cite="/s">x</del>"#)
        }
    }
#endif
