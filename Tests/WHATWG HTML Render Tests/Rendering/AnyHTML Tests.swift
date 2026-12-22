#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `AnyHTML Tests` {

        @Test
        func `AnyHTML wraps HTML.Text`() throws {
            let text = WHATWG.HTML.Text("Hello")
            let anyHTML: WHATWG.HTML.Erased = .init(text)
            let rendered = try String(anyHTML)
            #expect(rendered == "Hello")
        }

        @Test
        func `AnyHTML wraps HTML.Element`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            let anyHTML: WHATWG.HTML.Erased = .init(element)
            let rendered = try String(anyHTML)
            #expect(rendered.contains("<div>"))
            #expect(rendered.contains("Content"))
            #expect(rendered.contains("</div>"))
        }

        @Test
        func `AnyHTML wraps Empty`() throws {
            let empty = WHATWG.HTML.Empty()
            let anyHTML: WHATWG.HTML.Erased = .init(empty)
            let rendered = try String(anyHTML)
            #expect(rendered.isEmpty)
        }

        @Test
        func `AnyHTML closure initializer`() throws {
            let anyHTML = WHATWG.HTML.Erased {
                tag("span") {
                    WHATWG.HTML.Text("From closure")
                }
            }
            let rendered = try String(anyHTML)
            #expect(rendered.contains("<span>"))
            #expect(rendered.contains("From closure"))
        }

        @Test
        func `AnyHTML enables heterogeneous collections`() throws {
            let text = WHATWG.HTML.Text("Text")
            let div = tag("div") { WHATWG.HTML.Text("Div") }
            let span = tag("span") { WHATWG.HTML.Text("Span") }
            let elements: [WHATWG.HTML.Erased] = [
                .init(text),
                .init(div),
                .init(span),
            ]

            let html = WHATWG.HTML.Group {
                for element in elements {
                    element
                }
            }

            let rendered = try String(html)
            #expect(rendered.contains("Text"))
            #expect(rendered.contains("<div>"))
            #expect(rendered.contains("<span>"))
        }

        @Test
        func `AnyHTML preserves attributes`() throws {
            let element = tag("a") {
                WHATWG.HTML.Text("Link")
            }
            .attribute("href", "/page")
            .attribute("class", "nav-link")

            let anyHTML: WHATWG.HTML.Erased = .init(element)
            let rendered = try String(WHATWG.HTML.Document { anyHTML })
            #expect(rendered.contains("href=\"/page\""))
            #expect(rendered.contains("class=\"nav-link\""))
        }

        @Test
        func `AnyHTML preserves styles`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("Styled")
            }
            .inline(style: "color", "red")

            let anyHTML: WHATWG.HTML.Erased = .init(element)
            let rendered = try String(WHATWG.HTML.Document { anyHTML })
            #expect(rendered.contains("color:red"))
        }

        @Test
        func `AnyHTML can wrap AnyHTML`() throws {
            let text = WHATWG.HTML.Text("Inner")
            let inner: WHATWG.HTML.Erased = .init(text)
            let outer: WHATWG.HTML.Erased = .init(inner)
            let rendered = try String(outer)
            #expect(rendered == "Inner")
        }

        @Test
        func `AnyHTML with nested elements`() throws {
            let article = tag("article") {
                tag("h1") {
                    WHATWG.HTML.Text("Title")
                }
                tag("p") {
                    WHATWG.HTML.Text("Content")
                }
            }

            let anyHTML: WHATWG.HTML.Erased = .init(article)
            let rendered = try String(anyHTML)
            #expect(rendered.contains("<article>"))
            #expect(rendered.contains("<h1>"))
            #expect(rendered.contains("<p>"))
        }

        @Test
        func `AnyHTML for dynamic content selection`() throws {
            func createContent(type: String) -> WHATWG.HTML.Erased {
                switch type {
                case "header":
                    let h1 = tag("h1") { WHATWG.HTML.Text("Header") }
                    return .init(h1)

                case "paragraph":
                    let p = tag("p") { WHATWG.HTML.Text("Paragraph") }
                    return .init(p)

                default:
                    let text = WHATWG.HTML.Text("Default")
                    return .init(text)
                }
            }

            let headerRendered = try String(createContent(type: "header"))
            let paragraphRendered = try String(createContent(type: "paragraph"))
            let defaultRendered = try String(createContent(type: "other"))

            #expect(headerRendered.contains("<h1>"))
            #expect(paragraphRendered.contains("<p>"))
            #expect(defaultRendered == "Default")
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Any HTMLSnapshot Tests` {
            @Test
            func `AnyHTML type erasure snapshot`() {
                let h1 = tag("h1") { WHATWG.HTML.Text("Title") }
                let p1 = tag("p") { WHATWG.HTML.Text("First paragraph") }
                let p2 = tag("p") { WHATWG.HTML.Text("Second paragraph") }
                let elements: [WHATWG.HTML.Erased] = [
                    .init(h1),
                    .init(p1),
                    .init(p2),
                ]

                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("article") {
                            for element in elements {
                                element
                            }
                        }
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <article>
                          <h1>Title
                          </h1>
                          <p>First paragraph
                          </p>
                          <p>Second paragraph
                          </p>
                        </article>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
