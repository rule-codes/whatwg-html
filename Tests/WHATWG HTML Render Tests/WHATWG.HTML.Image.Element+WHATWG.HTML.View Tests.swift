#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Image.Element+WHATWG.HTML.View Tests` {
        @Test func `an img writes every attribute it holds`() throws {
            let html = try String(
                WHATWG.HTML.Image.Element(
                    src: "a.png",
                    alt: "A",
                    srcset: .init(value: "a.png 1x, b.png 2x"),
                    sizes: .init(value: "100vw"),
                    width: 640,
                    height: 400,
                    decoding: .async,
                    loading: .lazy,
                    fetchpriority: .high
                )
            )
            #expect(html == #"<img fetchpriority="high" loading="lazy" decoding="async" height="400" width="640" sizes="100vw" srcset="a.png 1x, b.png 2x" alt="A" src="a.png">"#)
        }
    }
#endif
