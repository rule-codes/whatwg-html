#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Anchor.Element Tests` {
        @Test func `the a element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Anchor.Element(
                attributionsrc: true,
                download: "a.pdf",
                href: .init(value: "/a"),
                hreflang: .init(value: "en"),
                ping: .init(value: "/p"),
                referrerpolicy: .init(value: "no-referrer"),
                rel: .init(value: "next"),
                target: "_blank"
            )
            let html = try String(element { "x" })
            #expect(html == #"<a target="_blank" rel="next" referrerpolicy="no-referrer" ping="/p" hreflang="en" href="/a" download="a.pdf" attributionsrc>x</a>"#)
        }
    }
#endif
