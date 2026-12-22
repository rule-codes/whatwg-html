#if Render
    import Byte
    import WHATWG_HTML_Render
    import IETF_RFC_8259
    import Testing
    import WHATWG_HTML

    @Suite struct `Script Tests` {
        @Test func `a script keeps its text and its attributes`() throws {
            let html = WHATWG.HTML.Script.Element(type: "module") { "let a = 1 < 2" }
            #expect(try String(html) == #"<script type="module">let a = 1 < 2</script>"#)
        }

        @Test func `a data block writes its JSON value so it cannot close the element`() throws {
            let value: IETF.RFC.`8259`.Value = .object(["name": .string("</script><!--")])
            let html = WHATWG.HTML.Script.Element(type: "application/ld+json")(json: value)
            #expect(try String(html) == #"<script type="application/ld+json">{"name":"\u003C/script>\u003C!--"}</script>"#)
        }

        @Test func `the JSON text of a data block is the same JSON value`() throws {
            let value: IETF.RFC.`8259`.Value = .object(["a": .string("<b>"), "c": ["</script>", nil]])
            let text = WHATWG.HTML.Script.Text(json: value)
            #expect(!text.description.contains("<"))
            let parsed = try IETF.RFC.`8259`.Decode.parse(text.description.utf8.map { Byte(bitPattern: $0) })
            #expect(parsed == value)
        }

        @Test func `scripts made in a loop are a view`() throws {
            let texts = [
                try WHATWG.HTML.Script.Text(validating: "a"),
                try WHATWG.HTML.Script.Text(validating: "b"),
            ]
            let html = tag("head") {
                for text in texts {
                    WHATWG.HTML.Script.Element { text }
                }
            }
            #expect(try String(html) == "<head><script>a</script><script>b</script></head>")
        }

        @Test func `text is written as it is, never rewritten`() throws {
            let text = try WHATWG.HTML.Script.Text(validating: "a = '<!-- x -->' + '</scriptx>'")
            let html = WHATWG.HTML.Script.Element { text }
            #expect(try String(html) == "<script>a = '<!-- x -->' + '</scriptx>'</script>")
        }
    }
#endif
