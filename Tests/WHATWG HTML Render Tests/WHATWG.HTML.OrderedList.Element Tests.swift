#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.OrderedList.Element Tests` {
        @Test func `the ol element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.OrderedList.Element(
                reversed: .init(),
                start: 3,
                type: .init(value: "a")
            )
            let html = try String(element { "x" })
            #expect(html == #"<ol type="a" start="3" reversed>x</ol>"#)
        }
    }
#endif
