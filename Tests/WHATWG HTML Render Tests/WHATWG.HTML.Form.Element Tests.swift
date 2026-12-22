#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Form.Element Tests` {
        @Test func `the form element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Form.Element(
                autocapitalize: .init(value: "words"),
                autocomplete: .on,
                name: .init(value: "n"),
                rel: .init(value: "next"),
                action: .init(value: "/a"),
                enctype: .init(value: "text/plain"),
                method: .post,
                novalidate: .init(),
                target: "_top"
            )
            let html = try String(element { "x" })
            #expect(html == #"<form target="_top" novalidate method="post" enctype="text/plain" action="/a" rel="next" name="n" autocomplete="on" autocapitalize="words">x</form>"#)
        }
    }
#endif
