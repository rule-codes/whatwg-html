#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Details.Element Tests` {
        @Test func `the details element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Details.Element(
                open: .init(),
                name: .init(value: "n")
            )
            let html = try String(element { "x" })
            #expect(html == #"<details name="n" open>x</details>"#)
        }
    }
#endif
