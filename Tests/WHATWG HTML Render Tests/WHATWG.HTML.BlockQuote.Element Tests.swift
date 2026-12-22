#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.BlockQuote.Element Tests` {
        @Test func `the blockquote element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.BlockQuote.Element(
                cite: .init(value: "/s")
            )
            let html = try String(element { "x" })
            #expect(html == #"<blockquote cite="/s">x</blockquote>"#)
        }
    }
#endif
