#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.BidirectionalTextOverride.Element Tests` {
        @Test func `the bdo element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.BidirectionalTextOverride.Element(
                dir: .init(value: "rtl")
            )
            let html = try String(element { "x" })
            #expect(html == #"<bdo dir="rtl">x</bdo>"#)
        }
    }
#endif
