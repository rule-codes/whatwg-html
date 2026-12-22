#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Document Tests` {

        @Test
        func `Document produces valid HTML structure`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
            }

            let rendered = try String(document)

            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<html>"))
            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("<body>"))
            #expect(rendered.contains("</html>"))
        }

        @Test
        func `Document includes head content`() throws {
            let document = WHATWG.HTML.Document(
                head: { tag("title") { WHATWG.HTML.Text("Page Title") } },
                body: { tag("main") { WHATWG.HTML.Text("Main content") } }
            )

            let rendered = try String(document)

            #expect(rendered.contains("<title>Page Title</title>"))
        }

        @Test
        func `Document includes style tag when styles present`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
                .inline(style: "color", "red")
            }

            let rendered = try String(document)

            #expect(rendered.contains("<style>"))
            #expect(rendered.contains("</style>"))
            #expect(rendered.contains("color:red"))
        }

        @Test
        func `Document omits style tag when no styles`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
            }

            let rendered = try String(document)

            #expect(!rendered.contains("<style>"))
        }

        @Test
        func `Document renders body content`() throws {
            let document = WHATWG.HTML.Document {
                tag("h1") {
                    WHATWG.HTML.Text("Welcome")
                }
                tag("p") {
                    WHATWG.HTML.Text("This is a paragraph")
                }
            }

            let rendered = try String(document)

            #expect(rendered.contains("<h1>Welcome</h1>"))
            #expect(rendered.contains("<p>This is a paragraph</p>"))
        }

        @Test
        func `Document preserves body attributes`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
                .attribute("id", "main")
                .attribute("class", "container")
            }

            let rendered = try String(document)

            #expect(rendered.contains("id=\"main\""))
            #expect(rendered.contains("class=\"container\""))
        }

        @Test
        func `Document collects styles in stylesheet`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Styled")
                }
                .inline(style: "color", "red")
                .inline(style: "margin", "10px")
            }

            let rendered = try String(document)

            #expect(rendered.contains("color:red"))
            #expect(rendered.contains("margin:10px"))
        }

        @Test
        func `Document collects multiple element styles`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("First")
                }
                .inline(style: "color", "red")

                tag("span") {
                    WHATWG.HTML.Text("Second")
                }
                .inline(style: "color", "blue")
            }

            let rendered = try String(document)

            #expect(rendered.contains("color:red"))
            #expect(rendered.contains("color:blue"))
        }

        @Test
        func `Document elements in correct order`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
            }

            let rendered = try String(document)

            let doctypeIndex = rendered.firstRange(of: "<!doctype html>")?.lowerBound
            let htmlIndex = rendered.firstRange(of: "<html>")?.lowerBound
            let headIndex = rendered.firstRange(of: "<head>")?.lowerBound
            let bodyIndex = rendered.firstRange(of: "<body>")?.lowerBound

            #expect(doctypeIndex != nil)
            #expect(htmlIndex != nil)
            #expect(headIndex != nil)
            #expect(bodyIndex != nil)

            if let d = doctypeIndex, let h = htmlIndex, let hd = headIndex, let b = bodyIndex {
                #expect(d < h)
                #expect(h < hd)
                #expect(hd < b)
            }
        }

        @Test
        func `Document with empty body`() throws {
            let document = WHATWG.HTML.Document {
                WHATWG.HTML.Empty()
            }

            let rendered = try String(document)

            #expect(rendered.contains("<body>"))
            #expect(rendered.contains("</body>"))
        }

        @Test
        func `Document with empty head`() throws {
            let document = WHATWG.HTML.Document(
                head: { WHATWG.HTML.Empty() },
                body: { tag("div") { WHATWG.HTML.Text("Body") } }
            )

            let rendered = try String(document)

            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("</head>"))

            #expect(!rendered.contains("<style>"))
        }

        @Test
        func `Document with complex nested content`() throws {
            let document = WHATWG.HTML.Document {
                tag("header") {
                    tag("nav") {
                        tag("ul") {
                            tag("li") { tag("a") { WHATWG.HTML.Text("Home") }.attribute("href", "/") }
                            tag("li") { tag("a") { WHATWG.HTML.Text("About") }.attribute("href", "/about") }
                        }
                    }
                }
                tag("main") {
                    tag("article") {
                        tag("h1") { WHATWG.HTML.Text("Title") }
                        tag("p") { WHATWG.HTML.Text("Content") }
                    }
                }
                tag("footer") {
                    tag("p") { WHATWG.HTML.Text("Copyright 2024") }
                }
            }

            let rendered = try String(document)

            #expect(rendered.contains("<header>"))
            #expect(rendered.contains("<nav>"))
            #expect(rendered.contains("<main>"))
            #expect(rendered.contains("<article>"))
            #expect(rendered.contains("<footer>"))
        }

        @Test
        func `Document with media query styles`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Responsive")
                }
                .inline(
                    style: "width",
                    "100%",
                    atRule: .init(rawValue: "@media (min-width: 768px)"),
                    selector: nil,
                    pseudo: nil
                )
            }

            let rendered = try String(document)

            #expect(rendered.contains("@media (min-width: 768px)"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Document Snapshot Tests` {
            @Test
            func `Full document snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document(
                        head: {
                            tag("title") {
                                WHATWG.HTML.Text("Test Page")
                            }
                            tag("meta")
                                .attribute("charset", "utf-8")
                        },
                        body: {
                            tag("main") {
                                tag("h1") {
                                    WHATWG.HTML.Text("Hello, World!")
                                }
                                tag("p") {
                                    WHATWG.HTML.Text("This is a test document.")
                                }
                            }
                        }
                    )
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <title>Test Page
                        </title>
                        <meta charset="utf-8">
                      </head>
                      <body>
                        <main>
                          <h1>Hello, World!
                          </h1>
                          <p>This is a test document.
                          </p>
                        </main>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
