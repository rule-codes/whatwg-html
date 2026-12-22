#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Input.Element+WHATWG.HTML.View Tests` {
        @Test func `a text input writes its value and limits`() throws {
            let element = WHATWG.HTML.Input.Element(name: .init(value: "n"), type: .text(.init(value: "v", maxlength: 9, minlength: 1, placeholder: "p", readonly: .init(), required: .init())))
            let html = try String(element)
            #expect(html == #"<input required readonly placeholder="p" minlength="1" maxlength="9" value="v" type="text" name="n">"#)
        }

        @Test func `a checkbox writes whether it is checked`() throws {
            let element = WHATWG.HTML.Input.Element(name: .init(value: "n"), type: .checkbox(.init(value: "v", checked: .init(), required: .init())))
            let html = try String(element)
            #expect(html == #"<input required checked value="v" type="checkbox" name="n">"#)
        }

        @Test func `a hidden input writes its value`() throws {
            let element = WHATWG.HTML.Input.Element(name: .init(value: "n"), type: .hidden(.init(value: "v")))
            let html = try String(element)
            #expect(html == #"<input value="v" type="hidden" name="n">"#)
        }

        @Test func `a submit input writes its value`() throws {
            let element = WHATWG.HTML.Input.Element(name: .init(value: "n"), type: .submit(.init(value: "v")))
            let html = try String(element)
            #expect(html == #"<input value="v" type="submit" name="n">"#)
        }
    }
#endif
