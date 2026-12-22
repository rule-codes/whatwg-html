#if Render
    import Cardinal
    import Dictionary_Ordered
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTML.Context Tests` {

        @Test
        func `HTML.Context default initialization`() {
            let context = WHATWG.HTML.Context()
            #expect(context.attributes.isEmpty)
            #expect(context.styles.isEmpty)
            #expect(context.currentIndentation.isEmpty)
        }

        @Test
        func `HTML.Context with custom configuration`() {
            let config = WHATWG.HTML.Render.Configuration.pretty
            let context = WHATWG.HTML.Context(config)
            #expect(context.configuration.indentation == config.indentation)
            #expect(context.configuration.newline == config.newline)
        }

        @Test
        func `HTML.Context empty stylesheet`() {
            let context = WHATWG.HTML.Context()
            let stylesheet = context.stylesheet

            #expect(stylesheet.isEmpty)
        }

        @Test
        func `HTML.Context stylesheet with styles`() {
            var context = WHATWG.HTML.Context()
            let style = WHATWG.HTML.Style.Rule(declaration: "color:red")
            _ = context.register(style)

            let stylesheet = context.stylesheet
            #expect(stylesheet.contains("color:red"))
        }

        @Test
        func `A style registered in one context is in no other`() {
            var context = WHATWG.HTML.Context()
            _ = context.register(WHATWG.HTML.Style.Rule(declaration: "color:red"))

            #expect(!context.styles.isEmpty)
            #expect(WHATWG.HTML.Context().styles.isEmpty)
        }

        @Test
        func `HTML.Context stylesheet with media query`() {
            var context = WHATWG.HTML.Context()
            let atRule = WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 768px)")
            let style = WHATWG.HTML.Style.Rule(declaration: "display:none", atRule: atRule)
            _ = context.register(style)

            let stylesheet = context.stylesheet
            #expect(stylesheet.contains("@media (max-width: 768px)"))
            #expect(stylesheet.contains("display:none"))
        }

        @Test
        func `HTML.Context stylesheet with forceImportant`() {
            var config = WHATWG.HTML.Render.Configuration.default
            config = WHATWG.HTML.Render.Configuration(
                forceImportant: true,
                indentation: config.indentation,
                newline: config.newline,
                reservedCapacity: Cardinal(UInt(clamping: config.reservedCapacity))
            )
            var context = WHATWG.HTML.Context(config)
            let style = WHATWG.HTML.Style.Rule(declaration: "color:blue")
            _ = context.register(style)

            let stylesheet = context.stylesheet
            #expect(stylesheet.contains("!important"))
        }

        @Test
        func `HTML.Context attribute storage`() {
            var context = WHATWG.HTML.Context()
            context.attributes["class"] = "test-class"
            context.attributes["id"] = "test-id"

            #expect(context.attributes["class"] == "test-class")
            #expect(context.attributes["id"] == "test-id")
            #expect(context.attributes.count == 2)
        }

        @Test
        func `HTML.Context attributes preserve order`() {
            var context = WHATWG.HTML.Context()
            context.attributes["a"] = "first"
            context.attributes["b"] = "second"
            context.attributes["c"] = "third"

            var keys: [String] = []
            context.attributes.forEach { key, _ in keys.append(key) }
            #expect(keys == ["a", "b", "c"])
        }

        @Test
        func `HTML.Context indentation tracking`() {
            var context = WHATWG.HTML.Context(.pretty)
            #expect(context.currentIndentation.isEmpty)

            context.currentIndentation.append(contentsOf: context.configuration.indentation)
            #expect(!context.currentIndentation.isEmpty)
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `HTMLContext Snapshot Tests` {
            @Test
            func `HTML.Context stylesheet rendering snapshot`() {

                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            WHATWG.HTML.Text("Styled content")
                        }
                        .inline(style: "color", "red")
                        .inline(style: "padding", "10px")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .padding-0{padding:10px}
                          .color-1{color:red}
                        </style>
                      </head>
                      <body>
                        <div class="padding-0 color-1">Styled content
                        </div>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
