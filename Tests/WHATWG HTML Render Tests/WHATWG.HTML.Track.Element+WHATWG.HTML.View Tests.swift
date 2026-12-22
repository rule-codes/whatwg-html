#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Track.Element+WHATWG.HTML.View Tests` {
        @Test func `the track element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Track.Element(
                default: .init(),
                kind: .init(value: "captions"),
                src: .init(value: "a.vtt"),
                srclang: .init(value: "en"),
                label: .init(value: "l")
            )
            let html = try String(element)
            #expect(html == #"<track srclang="en" src="a.vtt" label="l" kind="captions" default>"#)
        }
    }
#endif
