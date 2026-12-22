#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTML.Document Tests` {

        @Test
        func `HTML.Document with body only`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    WHATWG.HTML.Text("Content")
                }
            }

            let rendered = try String(document)
            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<html>"))
            #expect(rendered.contains("<body>"))
            #expect(rendered.contains("Content"))
            #expect(rendered.contains("</body>"))
            #expect(rendered.contains("</html>"))
        }

        @Test
        func `HTML.Document with head and body`() throws {
            let document = WHATWG.HTML.Document {
                tag("main") {
                    WHATWG.HTML.Text("Main content")
                }
            } head: {
                tag("title") {
                    WHATWG.HTML.Text("Page Title")
                }
            }

            let rendered = try String(document)
            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("<title>Page Title"))
            #expect(rendered.contains("</head>"))
            #expect(rendered.contains("Main content"))
        }

        @Test
        func `HTML.Document with disfavored initializer - head first`() throws {
            let document = WHATWG.HTML.Document(
                head: {
                    tag("title") {
                        WHATWG.HTML.Text("Title First")
                    }
                },
                body: {
                    WHATWG.HTML.Text("Body content")
                }
            )

            let rendered = try String(document)
            #expect(rendered.contains("Title First"))
            #expect(rendered.contains("Body content"))
        }

        @Test
        func `HTML.Document with empty head`() throws {
            let document = WHATWG.HTML.Document {
                WHATWG.HTML.Text("Just body")
            }

            let rendered = try String(document)
            #expect(rendered.contains("<head>"))
            #expect(rendered.contains("</head>"))
            #expect(rendered.contains("Just body"))
        }

        @Test
        func `HTML.Document includes doctype`() throws {
            let document = WHATWG.HTML.Document {
                WHATWG.HTML.Empty()
            }

            let rendered = try String(document)
            #expect(rendered.hasPrefix("<!doctype html>"))
        }

        @Test
        func `HTML.Document includes style element in head`() throws {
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
        func `HTML.Document with meta tags`() throws {
            let document = WHATWG.HTML.Document {
                tag("h1") {
                    WHATWG.HTML.Text("Hello")
                }
            } head: {
                tag("meta")
                    .attribute("charset", "utf-8")
                tag("meta")
                    .attribute("name", "viewport")
                    .attribute("content", "width=device-width, initial-scale=1")
                tag("title") {
                    WHATWG.HTML.Text("Test Page")
                }
            }

            let rendered = try String(document)
            #expect(rendered.contains("charset=\"utf-8\""))
            #expect(rendered.contains("name=\"viewport\""))
            #expect(rendered.contains("width=device-width"))
        }

        @Test
        func `HTML.Document with multiple body elements`() throws {
            let document = WHATWG.HTML.Document {
                tag("header") {
                    WHATWG.HTML.Text("Header")
                }
                tag("main") {
                    WHATWG.HTML.Text("Main")
                }
                tag("footer") {
                    WHATWG.HTML.Text("Footer")
                }
            }

            let rendered = try String(document)
            #expect(rendered.contains("<header>"))
            #expect(rendered.contains("<main>"))
            #expect(rendered.contains("<footer>"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `HTMLDocument Snapshot Tests` {
            @Test
            func `HTML.Document complete structure snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("header") {
                            tag("nav") {
                                tag("a") {
                                    WHATWG.HTML.Text("Home")
                                }
                                .attribute("href", "/")
                            }
                        }
                        tag("main") {
                            tag("h1") {
                                WHATWG.HTML.Text("Welcome")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("This is the main content.")
                            }
                        }
                        tag("footer") {
                            tag("p") {
                                WHATWG.HTML.Text("© 2025")
                            }
                        }
                    } head: {
                        tag("title") {
                            WHATWG.HTML.Text("My Page")
                        }
                        tag("meta")
                            .attribute("charset", "utf-8")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <title>My Page
                        </title>
                        <meta charset="utf-8">
                      </head>
                      <body>
                        <header>
                          <nav><a href="/">Home</a>
                          </nav>
                        </header>
                        <main>
                          <h1>Welcome
                          </h1>
                          <p>This is the main content.
                          </p>
                        </main>
                        <footer>
                          <p>© 2025
                          </p>
                        </footer>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `HTML.Document minimal snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        WHATWG.HTML.Text("Hello")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>Hello
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
