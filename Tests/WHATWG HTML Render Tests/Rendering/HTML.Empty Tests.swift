#if Render
    import WHATWG_HTML_Render
    import Testing

    @Suite
    struct `Empty Tests` {

        @Test
        func `Empty renders nothing`() throws {
            let empty = WHATWG.HTML.Empty()
            let rendered = try String(empty)
            #expect(rendered.isEmpty)
        }

        @Test
        func `Empty in composition`() throws {
            let group = WHATWG.HTML.Group {
                WHATWG.HTML.Text("before")
                WHATWG.HTML.Empty()
                WHATWG.HTML.Text("after")
            }

            let rendered = try String(group)
            #expect(rendered == "beforeafter")
        }

        @Test
        func `Empty with attributes does nothing`() throws {
            let empty = WHATWG.HTML.Empty()
                .attribute("class", "test")
                .attribute("id", "empty")

            let rendered = try String(empty)
            #expect(rendered.isEmpty)
        }

        @Test
        func `Empty in conditional rendering`() throws {
            struct TestHTML: WHATWG.HTML.View {
                let showContent = false

                var body: some WHATWG.HTML.View {
                    if showContent {
                        WHATWG.HTML.Text("visible")
                    } else {
                        WHATWG.HTML.Empty()
                    }
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered.isEmpty)
        }

        @Test
        func `Multiple Empty elements`() throws {
            let group = WHATWG.HTML.Group {
                WHATWG.HTML.Empty()
                WHATWG.HTML.Empty()
                WHATWG.HTML.Empty()
            }

            let rendered = try String(group)
            #expect(rendered.isEmpty)
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Empty Snapshot Tests` {
            @Test
            func `Empty in conditional content snapshot`() {
                let showContent = false
                let showAlternate = true

                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("h1") {
                                WHATWG.HTML.Text("Content Display")
                            }

                            if showContent {
                                tag("section") {
                                    WHATWG.HTML.Text("Main content here")
                                }
                            } else {
                                WHATWG.HTML.Empty()
                            }

                            if showAlternate {
                                tag("aside") {
                                    WHATWG.HTML.Text("Alternate content")
                                }
                            } else {
                                WHATWG.HTML.Empty()
                            }

                            tag("footer") {
                                WHATWG.HTML.Text("Footer always shows")
                            }
                        }
                        .attribute("class", "container")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div class="container">
                          <h1>Content Display
                          </h1>
                          <aside>Alternate content
                          </aside>
                          <footer>Footer always shows
                          </footer>
                        </div>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `Empty mixed with content snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("article") {
                            tag("h1") {
                                WHATWG.HTML.Text("Article Title")
                            }

                            WHATWG.HTML.Empty()

                            tag("p") {
                                WHATWG.HTML.Text("First paragraph of content.")
                            }

                            WHATWG.HTML.Empty()

                            tag("p") {
                                WHATWG.HTML.Text("Second paragraph of content.")
                            }

                            WHATWG.HTML.Empty()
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
                          <h1>Article Title
                          </h1>
                          <p>First paragraph of content.
                          </p>
                          <p>Second paragraph of content.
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
