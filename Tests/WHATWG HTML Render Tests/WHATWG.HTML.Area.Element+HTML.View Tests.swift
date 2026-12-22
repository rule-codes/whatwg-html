#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Area.Element+HTML.View Tests` {
        @Test func `the area element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Area.Element(
                shape: .rect(coords: "0,0,1,1"),
                alt: .init(value: "a"),
                href: .init(value: "/a"),
                download: "a.pdf",
                ping: .init(value: "/p"),
                referrerpolicy: .init(value: "no-referrer"),
                rel: .init(value: "next"),
                target: "_top"
            )
            let html = try String(element)
            #expect(html == #"<area target="_top" rel="next" referrerpolicy="no-referrer" ping="/p" download="a.pdf" href="/a" alt="a" shape="rect" coords="0,0,1,1">"#)
        }
    }
#endif
