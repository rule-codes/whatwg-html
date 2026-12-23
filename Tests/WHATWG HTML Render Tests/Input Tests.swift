#if Render
    import IETF_RFC_2045
    import IETF_RFC_5646
    import IETF_RFC_6531
    import ISO_8601_1
    import WHATWG_HTML
    import WHATWG_HTML_Render
    import Testing

    @Suite struct `Input Tests` {
        @available(*, deprecated)
        @Test func `each input shortcut writes its type and name`() throws {
            #expect(try String(WHATWG.HTML.Input.Element.button(name: "n")) == "<input type=\"button\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.checkbox(name: "n")) == "<input type=\"checkbox\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.color(name: "n")) == "<input type=\"color\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.date(name: "n")) == "<input type=\"date\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.email(name: "n")) == "<input type=\"email\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.file(name: "n")) == "<input type=\"file\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.hidden(name: "n")) == "<input type=\"hidden\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.month(name: "n")) == "<input type=\"month\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.number(name: "n")) == "<input type=\"number\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.password(name: "n")) == "<input type=\"password\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.radio(name: "n")) == "<input type=\"radio\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.range(name: "n")) == "<input type=\"range\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.reset(name: "n")) == "<input type=\"reset\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.search(name: "n")) == "<input type=\"search\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.submit(name: "n")) == "<input type=\"submit\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.tel(name: "n")) == "<input type=\"tel\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.text(name: "n")) == "<input type=\"text\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.time(name: "n")) == "<input type=\"time\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.url(name: "n")) == "<input type=\"url\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.week(name: "n")) == "<input type=\"week\" name=\"n\">")
            #expect(try String(WHATWG.HTML.Input.Element.image(name: "n", src: "a.png", formId: "f", form: .init())) == "<input src=\"a.png\" form=\"f\" type=\"image\" name=\"n\">")
        }
    }
#endif
