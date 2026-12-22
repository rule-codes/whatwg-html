#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Frame.Element Tests` {
        @Test func `the frame element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Frame.Element(
                src: .init(value: "a.html"),
                name: .init(value: "n"),
                noresize: .init(),
                scrolling: .init(value: "no"),
                marginheight: 2,
                marginwidth: 3,
                frameborder: 0
            )
            let html = try String(element { "x" })
            #expect(html == #"<frame frameborder="0" marginwidth="3" marginheight="2" scrolling="no" noresize name="n" src="a.html">"#)
        }
    }
#endif
