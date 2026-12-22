#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Video.Element Tests` {
        @Test func `the video element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Video.Element(
                src: .init(value: "a.mp4"),
                controls: .init(),
                autoplay: .init(),
                poster: .init(value: "p.png"),
                loop: .init(),
                muted: .init(),
                width: 3,
                height: 2,
                preload: .init(value: "none"),
                playsinline: .init(),
                crossorigin: .init(value: "anonymous"),
                controlslist: .init(value: "nodownload"),
                disablepictureinpicture: .init(),
                disableremoteplayback: .init()
            )
            let html = try String(element { "x" })
            #expect(
                html
                    == #"<video disableremoteplayback disablepictureinpicture controlslist="nodownload" crossorigin="anonymous" playsinline preload="none" height="2" width="3" muted loop poster="p.png" autoplay controls src="a.mp4">x</video>"#
            )
        }
    }
#endif
