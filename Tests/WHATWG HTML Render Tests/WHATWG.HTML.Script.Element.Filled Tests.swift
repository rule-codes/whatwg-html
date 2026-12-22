#if Render
    import Byte
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import IETF_RFC_8259
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Script.Element.Filled Tests` {
        @Test func `a filled script writes its source and its JSON`() throws {
            let element = WHATWG.HTML.Script.Element(src: .init(value: "a.js"), defer: .init(), type: .init(value: "module"))
            let html = try String(element(json: .string("</a>")))
            #expect(html == #"<script type="module" defer src="a.js">"\u003C/a>"</script>"#)
        }

        @Test func `a script keeps its text and its attributes`() throws {
            let html = try String(WHATWG.HTML.Script.Element(type: "module") { "let a = 1 < 2" })
            #expect(html == #"<script type="module">let a = 1 < 2</script>"#)
        }

        @Test func `a data block writes its JSON so it cannot close the element`() throws {
            let html = try String(WHATWG.HTML.Script.Element(type: "application/ld+json")(json: .object(["name": .string("</script><!--")])))
            #expect(html == #"<script type="application/ld+json">{"name":"\u003C/script>\u003C!--"}</script>"#)
        }

        @Test func `the JSON text of a data block is the same JSON value`() throws {
            let value: IETF.RFC.`8259`.Value = .object(["a": .string("<b>"), "c": ["</script>", nil]])
            let text = WHATWG.HTML.Script.Text(json: value)
            let parsed = try IETF.RFC.`8259`.Decode.parse(text.description.utf8.map { Byte(bitPattern: $0) })
            #expect(parsed == value)
        }

        @Test func `scripts made in a loop are a view`() throws {
            let texts = [
                try WHATWG.HTML.Script.Text(validating: "a"),
                try WHATWG.HTML.Script.Text(validating: "b"),
            ]
            let html = try String(
                tag("head") {
                    for text in texts {
                        WHATWG.HTML.Script.Element { text }
                    }
                }
            )
            #expect(html == "<head><script>a</script><script>b</script></head>")
        }

        @Test func `script text is written as it is`() throws {
            let text = try WHATWG.HTML.Script.Text(validating: "a = '<!-- x -->' + '</scriptx>'")
            let html = try String(WHATWG.HTML.Script.Element { text })
            #expect(html == "<script>a = '<!-- x -->' + '</scriptx>'</script>")
        }
    }
#endif
