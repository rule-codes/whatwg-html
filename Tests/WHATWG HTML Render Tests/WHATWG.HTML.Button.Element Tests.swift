#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Button.Element Tests` {
        @Test func `the button element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Button.Element(
                type: .init(value: "submit"),
                disabled: .init(),
                form: .init(value: "f"),
                name: .init(value: "n"),
                value: "v",
                autofocus: .init(),
                formaction: .init(value: "/a"),
                formenctype: .init(value: "text/plain"),
                formmethod: .init(value: "post"),
                formnovalidate: .init(),
                formtarget: .init(value: "_top"),
                popovertarget: .init(value: "menu"),
                popovertargetaction: .init(value: "show")
            )
            let html = try String(element { "x" })
            #expect(
                html
                    == #"<button popovertargetaction="show" popovertarget="menu" formtarget="_top" formnovalidate formmethod="post" formenctype="text/plain" formaction="/a" autofocus value="v" name="n" form="f" disabled type="submit">x</button>"#
            )
        }
    }
#endif
