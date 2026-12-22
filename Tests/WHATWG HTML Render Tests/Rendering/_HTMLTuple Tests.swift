#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    enum `_HTMLTuple Tests` {}

    extension `_HTMLTuple Tests` {
        @Suite
        struct `_Tuple Tests` {

            @Test
            func `_Tuple renders multiple elements`() throws {

                let html = WHATWG.HTML.Group {
                    tag("h1") {
                        WHATWG.HTML.Text("Title")
                    }
                    tag("p") {
                        WHATWG.HTML.Text("Paragraph")
                    }
                    tag("footer") {
                        WHATWG.HTML.Text("Footer")
                    }
                }

                let rendered = try String(html)
                #expect(rendered.contains("<h1>Title</h1>"))
                #expect(rendered.contains("<p>Paragraph</p>"))
                #expect(rendered.contains("<footer>Footer</footer>"))
            }

            @Test
            func `_Tuple with two elements`() throws {
                let html = WHATWG.HTML.Group {
                    WHATWG.HTML.Text("First")
                    WHATWG.HTML.Text("Second")
                }

                let rendered = try String(html)
                #expect(rendered == "FirstSecond")
            }

            @Test
            func `_Tuple with single element`() throws {
                let html = WHATWG.HTML.Group {
                    tag("div") {
                        WHATWG.HTML.Text("Only one")
                    }
                }

                let rendered = try String(html)
                #expect(rendered.contains("<div>"))
                #expect(rendered.contains("Only one"))
            }

            @Test
            func `_Tuple isolates attributes between elements`() throws {
                let html = WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("First div")
                    }
                    .attribute("class", "first")

                    tag("div") {
                        WHATWG.HTML.Text("Second div")
                    }
                    .attribute("class", "second")
                }

                let rendered = try String(html)
                #expect(rendered.contains("class=\"first\""))
                #expect(rendered.contains("class=\"second\""))

                let firstDivRange = rendered.firstRange(of: "First div")!
                let secondDivRange = rendered.firstRange(of: "Second div")!
                let firstClassRange = rendered.firstRange(of: "class=\"first\"")!
                let secondClassRange = rendered.firstRange(of: "class=\"second\"")!
                #expect(firstClassRange.lowerBound < firstDivRange.lowerBound)
                #expect(secondClassRange.lowerBound < secondDivRange.lowerBound)
            }

            @Test
            func `_Tuple with nested groups`() throws {
                let html = WHATWG.HTML.Group {
                    tag("header") {
                        WHATWG.HTML.Text("Header")
                    }
                    WHATWG.HTML.Group {
                        tag("main") {
                            WHATWG.HTML.Text("Main content")
                        }
                        tag("aside") {
                            WHATWG.HTML.Text("Sidebar")
                        }
                    }
                    tag("footer") {
                        WHATWG.HTML.Text("Footer")
                    }
                }

                let rendered = try String(html)
                #expect(rendered.contains("<header>"))
                #expect(rendered.contains("<main>"))
                #expect(rendered.contains("<aside>"))
                #expect(rendered.contains("<footer>"))
            }

            @Test
            func `_Tuple with mixed content types`() throws {
                let html = WHATWG.HTML.Group {
                    WHATWG.HTML.Text("Plain text")
                    tag("br")
                    WHATWG.HTML.Raw("<strong>Raw HTML</strong>")
                    tag("p") {
                        WHATWG.HTML.Text("Paragraph")
                    }
                }

                let rendered = try String(WHATWG.HTML.Document { html })
                #expect(rendered.contains("Plain text"))
                #expect(rendered.contains("<br>"))
                #expect(rendered.contains("<strong>Raw HTML</strong>"))
                #expect(rendered.contains("<p>"))
            }

            @Test
            func `_Tuple with void and regular elements`() throws {
                let html = WHATWG.HTML.Group {
                    tag("input")
                        .attribute("type", "text")
                    tag("label") {
                        WHATWG.HTML.Text("Name")
                    }
                    tag("br")
                    tag("input")
                        .attribute("type", "submit")
                }

                let rendered = try String(WHATWG.HTML.Document { html })
                #expect(rendered.contains("type=\"text\""))
                #expect(rendered.contains("<label>"))
                #expect(rendered.contains("<br>"))
                #expect(rendered.contains("type=\"submit\""))
            }

            @Test
            func `_Tuple propagates styles correctly`() throws {
                let html = WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("First")
                    }
                    .inline(style: "color", "red")

                    tag("div") {
                        WHATWG.HTML.Text("Second")
                    }
                    .inline(style: "color", "blue")
                }

                let rendered = try String(html)
                #expect(rendered.contains("color:red"))
                #expect(rendered.contains("color:blue"))
            }

            @Test
            func `_Tuple in document structure`() throws {
                let document = WHATWG.HTML.Document {
                    tag("header") {
                        tag("h1") {
                            WHATWG.HTML.Text("Site Title")
                        }
                    }
                    tag("nav") {
                        tag("a") { WHATWG.HTML.Text("Home") }.attribute("href", "/")
                        tag("a") { WHATWG.HTML.Text("About") }.attribute("href", "/about")
                    }
                    tag("main") {
                        tag("article") {
                            WHATWG.HTML.Text("Article content")
                        }
                    }
                    tag("footer") {
                        WHATWG.HTML.Text("© 2025")
                    }
                }

                let rendered = try String(document)
                #expect(rendered.contains("<header>"))
                #expect(rendered.contains("<nav>"))
                #expect(rendered.contains("<main>"))
                #expect(rendered.contains("<footer>"))
            }
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct ` Tuple Snapshot Tests` {
            @Test
            func `_Tuple page layout snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("header") {
                            tag("h1") {
                                WHATWG.HTML.Text("My Website")
                            }
                        }
                        tag("main") {
                            tag("p") {
                                WHATWG.HTML.Text("Welcome to my site.")
                            }
                        }
                        tag("footer") {
                            tag("small") {
                                WHATWG.HTML.Text("© 2025")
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
                        <header>
                          <h1>My Website
                          </h1>
                        </header>
                        <main>
                          <p>Welcome to my site.
                          </p>
                        </main>
                        <footer><small>© 2025</small>
                        </footer>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
