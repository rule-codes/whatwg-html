#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Doctype Tests` {

        @Test
        func `Doctype renders HTML5 doctype`() throws {
            let doctype = WHATWG.HTML.Doctype()
            let rendered = try String(doctype)
            #expect(rendered == "<!doctype html>")
        }

        @Test
        func `Doctype in document context`() throws {
            struct TestDocument: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Doctype()
                    tag("html") {
                        tag("body") {
                            WHATWG.HTML.Text("content")
                        }
                    }
                }
            }

            let document = TestDocument()
            let rendered = try String(document)
            #expect(rendered.hasPrefix("<!doctype html>"))
            #expect(rendered.contains("<html>"))
            #expect(rendered.contains("content"))
        }

        @Test
        func `Doctype with other HTML elements`() throws {
            let content = WHATWG.HTML.Group {
                WHATWG.HTML.Doctype()
                tag("html") {
                    tag("head") {
                        tag("title") {
                            WHATWG.HTML.Text("Test Page")
                        }
                    }
                    tag("body") {
                        WHATWG.HTML.Text("Body content")
                    }
                }
            }

            let rendered = try String(content)
            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<title>Test Page</title>"))
            #expect(rendered.contains("Body content"))
        }

        @Test
        func `Multiple doctypes`() throws {
            let content = WHATWG.HTML.Group {
                WHATWG.HTML.Doctype()
                WHATWG.HTML.Doctype()
            }

            let rendered = try String(content)
            #expect(rendered == "<!doctype html><!doctype html>")
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Doctype Snapshot Tests` {
            @Test
            func `Doctype in complete document snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("h1") {
                                WHATWG.HTML.Text("HTML5 Document")
                            }
                            tag("p") {
                                WHATWG.HTML.Text(
                                    "This document starts with a proper HTML5 doctype declaration."
                                )
                            }
                        }
                    } head: {
                        tag("title") {
                            WHATWG.HTML.Text("Doctype Example")
                        }
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <title>Doctype Example
                        </title>
                      </head>
                      <body>
                        <div>
                          <h1>HTML5 Document
                          </h1>
                          <p>This document starts with a proper HTML5 doctype declaration.
                          </p>
                        </div>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
