#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.FencedFrame.Element Tests` {
        @Test func `the fencedframe element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.FencedFrame.Element(
                allow: .init(value: "fullscreen"),
                height: 2,
                width: 3
            )
            let html = try String(element { "x" })
            #expect(html == #"<fencedframe width="3" height="2" allow="fullscreen">x</fencedframe>"#)
        }
    }
#endif
