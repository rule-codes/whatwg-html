#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Embed.Element Tests` {
        @Test func `the embed element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Embed.Element(
                src: .init(value: "a.swf"),
                type: .init(value: "video/mp4"),
                width: 3,
                height: 2
            )
            let html = try String(element { "x" })
            #expect(html == #"<embed width="3" height="2" type="video/mp4" src="a.swf">"#)
        }
    }
#endif
