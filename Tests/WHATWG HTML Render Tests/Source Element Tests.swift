#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `Source Tests` {
        @Test func `a source writes its candidates as srcset`() throws {
            let html = WHATWG.HTML.Source.Element(type: "image/avif", srcset: .init(value: "a.avif 640w"), sizes: .init(value: "640px"))
            let text = try String(html)
            #expect(text.contains(#"srcset="a.avif 640w""#))
            #expect(!text.contains("imagesrcset"))
        }

        @Test func `a link writes its candidates as imagesrcset`() throws {
            let html = WHATWG.HTML.Link.Element(imagesrcset: .init(value: "a.avif 640w"))
            #expect(try String(html).contains(#"imagesrcset="a.avif 640w""#))
        }

        @Test func `an img writes every attribute it holds`() throws {
            let html = WHATWG.HTML.Image.Element(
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
            let text = try String(html)
            #expect(
                text
                    == #"<img fetchpriority="high" loading="lazy" decoding="async" height="400" width="640" sizes="100vw" srcset="a.png 1x, b.png 2x" alt="A" src="a.png">"#
            )
        }
    }
#endif
