#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.ExternalObject.Element Tests` {
        @Test func `the object element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.ExternalObject.Element(
                data: .init(value: "a.pdf"),
                type: .init(value: "application/pdf"),
                form: .init(value: "f"),
                name: .init(value: "n"),
                height: 2,
                width: 3,
                usemap: "#m"
            )
            let html = try String(element { "x" })
            #expect(html == ##"<object usemap="#m" width="3" height="2" name="n" form="f" type="application/pdf" data="a.pdf">x</object>"##)
        }
    }
#endif
