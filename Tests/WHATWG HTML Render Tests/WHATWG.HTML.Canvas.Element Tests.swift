#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Canvas.Element Tests` {
        @Test func `the canvas element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Canvas.Element(
                width: 3,
                height: 2
            )
            let html = try String(element { "x" })
            #expect(html == #"<canvas height="2" width="3">x</canvas>"#)
        }
    }
#endif
