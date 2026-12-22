#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Output.Element Tests` {
        @Test func `the output element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Output.Element(
                for: .init(value: "a"),
                form: .init(value: "f"),
                name: .init(value: "n")
            )
            let html = try String(element { "x" })
            #expect(html == #"<output name="n" form="f" for="a">x</output>"#)
        }
    }
#endif
