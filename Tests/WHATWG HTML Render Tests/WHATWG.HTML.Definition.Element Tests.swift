#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Definition.Element Tests` {
        @Test func `the dfn element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Definition.Element(
                title: .init(value: "t")
            )
            let html = try String(element { "x" })
            #expect(html == #"<dfn title="t">x</dfn>"#)
        }
    }
#endif
