#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Textarea.Element Tests` {
        @Test func `the textarea element writes each value it holds as an attribute`() throws {
            let element = WHATWG.HTML.Textarea.Element(
                autocapitalize: .init(value: "words"),
                autocomplete: .on,
                autocorrect: .init(value: "off"),
                autofocus: .init(),
                cols: 20,
                dirname: .init(value: "d"),
                disabled: .init(),
                form: .init(value: "f"),
                maxlength: 9,
                minlength: 1,
                name: .init(value: "n"),
                placeholder: .init(value: "p"),
                readonly: .init(),
                required: .init(),
                rows: 3,
                spellcheck: .init(),
                wrap: .init(value: "hard")
            )
            let html = try String(element { "x" })
            #expect(
                html
                    == #"<textarea wrap="hard" spellcheck="true" rows="3" required readonly placeholder="p" name="n" minlength="1" maxlength="9" form="f" disabled dirname="d" cols="20" autofocus autocorrect="off" autocomplete="on" autocapitalize="words">x</textarea>"#
            )
        }
    }
#endif
