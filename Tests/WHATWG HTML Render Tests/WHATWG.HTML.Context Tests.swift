#if Render
    import Byte
    import Dictionary_Ordered
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Context Tests` {
        @Test func `text is escaped, quotes kept`() {
            var context = WHATWG.HTML.Context(.default)
            context.text("a < b & \"c\"")
            let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == #"a &lt; b &amp; "c""#)
        }

        @Test func `a line, rule or page break writes its tag`() {
            var context = WHATWG.HTML.Context(.default)
            context.break(.line)
            context.break(.thematic)
            context.break(.page)
            let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == #"<br><hr><div style="page-break-after:always"></div>"#)
        }

        @Test func `an image escapes its source and text`() {
            var context = WHATWG.HTML.Context(.default)
            context.image(source: "a.png?x=1&y=2", alt: "\"q\"")
            let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == #"<img src="a.png?x=1&amp;y=2" alt="&quot;q&quot;">"#)
        }

        @Test func `raw bytes are written as they are`() {
            var context = WHATWG.HTML.Context(.default)
            context.write(raw: [Byte](utf8: "<b>"))
            let html = String(decoding: context.bytes.map(\.bitPattern), as: UTF8.self)
            #expect(html == "<b>")
        }

        @Test func `a second class value joins the first`() {
            var context = WHATWG.HTML.Context(.default)
            context.set(attribute: "class", "a")
            context.set(attribute: "class", "b")
            context.set(attribute: "id", "one")
            context.set(attribute: "id", "two")
            context.set(attribute: "title", nil)
            #expect(context.attributes["class"] == "a b")
            #expect(context.attributes["id"] == "two")
            #expect(context.attributes["title"] == nil)
        }

        @Test func `an added class follows the ones present`() {
            var context = WHATWG.HTML.Context(.default)
            context.add(class: "a")
            context.add(class: "b")
            #expect(context.attributes["class"] == "a b")
        }

        @Test func `the same style is registered once under one class name`() {
            var context = WHATWG.HTML.Context(.default)
            let first = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
            let again = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
            let other = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: ":hover")
            #expect([first, again, other] == ["color-0", "color-0", "color-1"])
            #expect(context.styles.count == 2)
        }

        @Test func `the stylesheet lists plain rules before at-rules`() {
            var context = WHATWG.HTML.Context(.default)
            _ = context.register(style: "color:blue", atRule: "@media print", selector: nil, pseudo: nil)
            _ = context.register(style: "color:red", atRule: nil, selector: "nav", pseudo: ":hover")
            let sheet: String = context.stylesheet
            let bytes: ContiguousArray<Byte> = context.stylesheet(baseIndentation: [])
            #expect(sheet == "nav .color-1:hover{color:red}@media print{.color-0{color:blue}}")
            #expect(bytes.count == sheet.utf8.count)
        }

        @Test func `a new context holds nothing`() {
            let context = WHATWG.HTML.Context(.pretty)
            #expect(context.attributes.isEmpty)
            #expect(context.styles.isEmpty)
            #expect(context.currentIndentation.isEmpty)
            #expect(context.configuration.newline == WHATWG.HTML.Render.Configuration.pretty.newline)
            #expect(context.stylesheet.isEmpty)
        }

        @Test func `at-rule groups keep the order of their first registration`() {
            var context = WHATWG.HTML.Context(.default)
            for atRule in [nil, "@media (prefers-color-scheme: dark)", "@media (min-width: 832px)", "@media (max-width: 831px)", "@media print"] {
                _ = context.register(style: "color:red", atRule: atRule, selector: nil, pseudo: nil)
            }
            let sheet: String = context.stylesheet
            #expect(
                sheet
                    == ".color-0{color:red}@media (prefers-color-scheme: dark){.color-1{color:red}}@media (min-width: 832px){.color-2{color:red}}@media (max-width: 831px){.color-3{color:red}}@media print{.color-4{color:red}}"
            )
        }

        @Test func `a forced configuration marks each declaration important`() {
            var context = WHATWG.HTML.Context(.email)
            _ = context.register(WHATWG.HTML.Style.Rule(declaration: "color:blue"))
            let sheet: String = context.stylesheet
            #expect(
                sheet == """

                    .color-0{color:blue !important}
                    """
            )
        }

        @Test func `a style registered in one context is in no other`() {
            var context = WHATWG.HTML.Context()
            _ = context.register(WHATWG.HTML.Style.Rule(declaration: "color:red"))
            #expect(!context.styles.isEmpty)
            #expect(WHATWG.HTML.Context().styles.isEmpty)
        }

        @Test func `the stylesheet is the same on every render`() {
            func render() -> String {
                var context = WHATWG.HTML.Context(.default)
                _ = context.register(style: "color:red", atRule: nil, selector: nil, pseudo: nil)
                _ = context.register(style: "color:blue", atRule: "@media only screen and (min-width: 600px)", selector: nil, pseudo: nil)
                _ = context.register(style: "color:green", atRule: "@media only screen and (min-width: 1200px)", selector: nil, pseudo: nil)
                _ = context.register(style: "color:red", atRule: "@media print", selector: nil, pseudo: nil)
                return context.stylesheet
            }

            let distinct = Swift.Set((0..<200).map { _ in render() })
            #expect(distinct.count == 1)
        }
    }
#endif
