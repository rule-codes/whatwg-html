#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Meta.Element+WHATWG.HTML.View Tests` {
        @Test func `the meta element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Meta.Element(
                charset: "utf-8",
                content: .init(value: "c"),
                httpEquiv: .init(value: "refresh"),
                media: .init(value: "print"),
                name: .init(value: "author"),
                property: .init(value: "og:title")
            )
            let html = try String(element)
            #expect(html == #"<meta property="og:title" name="author" media="print" http-equiv="refresh" content="c" charset="utf-8">"#)
        }
    }
#endif
