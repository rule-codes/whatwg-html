#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Source.Element+WHATWG.HTML.View Tests` {
        @Test func `the source element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Source.Element(
                type: .init(value: "video/mp4"),
                src: .init(value: "a.mp4"),
                srcset: .init(value: "a.png 1x"),
                sizes: .init(value: "any"),
                media: .init(value: "print"),
                height: 2,
                width: 3
            )
            let html = try String(element)
            #expect(html == #"<source width="3" height="2" media="print" sizes="any" srcset="a.png 1x" src="a.mp4" type="video/mp4">"#)
        }
    }
#endif
