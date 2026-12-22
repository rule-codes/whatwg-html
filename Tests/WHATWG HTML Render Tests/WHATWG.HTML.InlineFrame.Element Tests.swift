#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.InlineFrame.Element Tests` {
        @Test func `the iframe element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.InlineFrame.Element(
                src: .init(value: "a.html"),
                srcdoc: "d",
                name: .init(value: "n"),
                sandbox: "allow-forms",
                allowfullscreen: .init(),
                allow: .init(value: "fullscreen"),
                width: 3,
                height: 2,
                loading: .init(value: "lazy"),
                referrerpolicy: .init(value: "no-referrer")
            )
            let html = try String(element { "x" })
            #expect(
                html
                    == #"<iframe referrerpolicy="no-referrer" loading="lazy" height="2" width="3" allow="fullscreen" allowfullscreen name="n" sandbox="allow-forms" src="a.html" srcdoc="d">x</iframe>"#
            )
        }
    }
#endif
