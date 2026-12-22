#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Audio.Element Tests` {
        @Test func `the audio element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Audio.Element(
                src: .init(value: "a.mp3"),
                controls: .init(),
                autoplay: .init(),
                loop: .init(),
                muted: .init(),
                preload: .init(value: "none"),
                crossorigin: .init(value: "anonymous"),
                controlslist: .init(value: "nodownload"),
                disableremoteplayback: .init()
            )
            let html = try String(element { "x" })
            #expect(html == #"<audio disableremoteplayback controlslist="nodownload" preload="none" crossorigin="anonymous" muted loop autoplay controls src="a.mp3">x</audio>"#)
        }
    }
#endif
