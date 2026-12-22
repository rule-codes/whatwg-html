#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTML.Document.Protocol Tests` {

        @Test
        func `Basic HTML document structure`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Body content")
                }
            } head: {
                tag("title") {
                    WHATWG.HTML.Text("Test Title")
                }
            }

            let rendered = try String(document)
            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<html"))
            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("<title>Test Title</title>"))
            #expect(rendered.contains("</head>"))
            #expect(rendered.contains("<body>"))
            #expect(rendered.contains("Body content"))
            #expect(rendered.contains("</body>"))
            #expect(rendered.contains("</html>"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `HTMLDocument Protocol Snapshot Tests` {
            @Test
            func `Complete HTML document snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("main") {
                            tag("section") {
                                tag("h1") {
                                    WHATWG.HTML.Text("Welcome to Our Site")
                                }
                                tag("p") {
                                    WHATWG.HTML.Text("This is a complete HTML document with proper structure.")
                                }
                            }
                            tag("aside") {
                                tag("h2") {
                                    WHATWG.HTML.Text("Sidebar")
                                }
                                tag("ul") {
                                    tag("li") {
                                        WHATWG.HTML.Text("Link 1")
                                    }
                                    tag("li") {
                                        WHATWG.HTML.Text("Link 2")
                                    }
                                }
                            }
                        }
                    } head: {
                        tag("title") {
                            WHATWG.HTML.Text("My Website")
                        }
                        tag("meta")
                            .attribute("charset", "utf-8")
                        tag("meta")
                            .attribute("name", "viewport")
                            .attribute("content", "width=device-width, initial-scale=1")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <title>My Website
                        </title>
                        <meta charset="utf-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1">
                      </head>
                      <body>
                        <main>
                          <section>
                            <h1>Welcome to Our Site
                            </h1>
                            <p>This is a complete HTML document with proper structure.
                            </p>
                          </section>
                          <aside>
                            <h2>Sidebar
                            </h2>
                            <ul>
                              <li>Link 1
                              </li>
                              <li>Link 2
                              </li>
                            </ul>
                          </aside>
                        </main>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
