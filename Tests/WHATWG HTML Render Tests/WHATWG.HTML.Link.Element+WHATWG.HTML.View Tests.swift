#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Link.Element+WHATWG.HTML.View Tests` {
        @Test func `the link element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Link.Element(
                as: .init(value: "style"),
                blocking: .init(value: "render"),
                crossorigin: .init(value: "anonymous"),
                disabled: .init(),
                fetchpriority: .init(value: "high"),
                href: .init(value: "a.css"),
                hreflang: .init(value: "en"),
                imagesizes: .init(value: "10px"),
                imagesrcset: .init(value: "a.png 1x"),
                integrity: .init(value: "sha256-a"),
                media: .init(value: "print"),
                referrerpolicy: .init(value: "no-referrer"),
                rel: .init(value: "stylesheet"),
                sizes: .init(value: "any"),
                title: .init(value: "t"),
                type: .init(value: "text/css")
            )
            let html = try String(element)
            #expect(
                html
                    == #"<link type="text/css" title="t" sizes="any" rel="stylesheet" referrerpolicy="no-referrer" media="print" integrity="sha256-a" imagesrcset="a.png 1x" imagesizes="10px" hreflang="en" href="a.css" fetchpriority="high" disabled crossorigin="anonymous" blocking="render" as="style">"#
            )
        }
    }
#endif
