#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Optional Tests` {

        @Test
        func `Optional some renders content`() throws {
            let optionalHTML: WHATWG.HTML.Text? = WHATWG.HTML.Text("Present")
            let rendered = try String(WHATWG.HTML.Group { optionalHTML })
            #expect(rendered == "Present")
        }

        @Test
        func `Optional none renders nothing`() throws {
            let optionalHTML: WHATWG.HTML.Text? = nil
            let rendered = try String(WHATWG.HTML.Group { optionalHTML })
            #expect(rendered.isEmpty)
        }

        @Test
        func `Optional in builder with some value`() throws {
            struct ConditionalContent: WHATWG.HTML.View {
                let showOptional: Bool

                var body: some WHATWG.HTML.View {
                    let optionalContent: WHATWG.HTML.Text? = showOptional ? WHATWG.HTML.Text("Optional present") : nil
                    WHATWG.HTML.Group {
                        tag("div") {
                            WHATWG.HTML.Text("Always present")
                        }
                        optionalContent
                    }
                }
            }

            let rendered = try String(ConditionalContent(showOptional: true))
            #expect(rendered.contains("Always present"))
            #expect(rendered.contains("Optional present"))
        }

        @Test
        func `Optional in builder with none value`() throws {
            struct ConditionalContent: WHATWG.HTML.View {
                let showOptional: Bool

                var body: some WHATWG.HTML.View {
                    let optionalContent: WHATWG.HTML.Text? = showOptional ? WHATWG.HTML.Text("Optional present") : nil
                    WHATWG.HTML.Group {
                        tag("div") {
                            WHATWG.HTML.Text("Always present")
                        }
                        optionalContent
                    }
                }
            }

            let rendered = try String(ConditionalContent(showOptional: false))
            #expect(rendered.contains("Always present"))
            #expect(!rendered.contains("Optional present"))
        }

        @Test
        func `Nested optional HTML`() throws {
            let inner: WHATWG.HTML.Text? = WHATWG.HTML.Text("Inner")
            let outer: WHATWG.HTML.Text?? = inner

            if let unwrapped = outer, let content = unwrapped {
                let rendered = try String(WHATWG.HTML.Group { content })
                #expect(rendered == "Inner")
            }
        }

        @Test
        func `Optional Group`() throws {
            let group: WHATWG.HTML.Group<WHATWG.HTML.Text>? = WHATWG.HTML.Group {
                WHATWG.HTML.Text("Grouped content")
            }

            let rendered = try String(WHATWG.HTML.Group { group })
            #expect(rendered == "Grouped content")
        }

        @Test
        func `Optional array element`() throws {
            let items = ["Item 1", "Item 2", nil, "Item 4"]

            let html = WHATWG.HTML.Group {
                for item in items {
                    let content: WHATWG.HTML.Text? = item.map { WHATWG.HTML.Text($0) }
                    content
                }
            }

            let rendered = try String(html)
            #expect(rendered.contains("Item 1"))
            #expect(rendered.contains("Item 2"))
            #expect(rendered.contains("Item 4"))
            #expect(!rendered.contains("Item 3"))
        }

        @Test
        func `Optional propagates context when present`() throws {

            let styledDiv = tag("div") {
                WHATWG.HTML.Text("Styled")
            }
            .inline(style: "color", "blue")
            let optionalElement: WHATWG.HTML.Erased? = .init(styledDiv)

            if let element = optionalElement {
                let rendered = try String(WHATWG.HTML.Document { element })
                #expect(rendered.contains("color:blue"))
            } else {
                #expect(Bool(false), "Optional should not be nil")
            }
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Optional Snapshot Tests` {
            @Test
            func `Optional content snapshot`() {
                struct OptionalList: WHATWG.HTML.View {
                    let items: [String?]

                    var body: some WHATWG.HTML.View {
                        tag("ul") {
                            for item in items {
                                if let text = item {
                                    tag("li") {
                                        WHATWG.HTML.Text(text)
                                    }
                                }
                            }
                        }
                    }
                }

                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        OptionalList(items: ["First", nil, "Third", "Fourth", nil])
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <ul>
                          <li>First
                          </li>
                          <li>Third
                          </li>
                          <li>Fourth
                          </li>
                        </ul>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
