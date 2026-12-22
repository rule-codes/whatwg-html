#if Render
    import WHATWG_HTML_Render
    import Testing

    @Suite
    struct `Group Tests` {

        @Test
        func `Group with multiple elements`() throws {
            let group = WHATWG.HTML.Group {
                WHATWG.HTML.Text("first")
                WHATWG.HTML.Text("second")
                WHATWG.HTML.Text("third")
            }

            let rendered = try String(group)
            #expect(rendered == "firstsecondthird")
        }

        @Test
        func `Group with mixed content types`() throws {
            let group = WHATWG.HTML.Group {
                WHATWG.HTML.Text("text")
                tag("span") {
                    WHATWG.HTML.Text("span content")
                }
                WHATWG.HTML.Text("more text")
            }

            let rendered = try String(WHATWG.HTML.Document { group })
            #expect(rendered.contains("text"))
            #expect(rendered.contains("<span>"))
            #expect(rendered.contains("span content"))
            #expect(rendered.contains("</span>"))
            #expect(rendered.contains("more text"))
        }

        @Test
        func `Empty Group`() throws {
            let group = WHATWG.HTML.Group {
                WHATWG.HTML.Empty()
            }

            let rendered = try String(group)
            #expect(rendered.isEmpty)
        }

        @Test
        func `Nested Groups`() throws {
            let outerGroup = WHATWG.HTML.Group {
                WHATWG.HTML.Text("outer start")
                WHATWG.HTML.Group {
                    WHATWG.HTML.Text("inner1")
                    WHATWG.HTML.Text("inner2")
                }
                WHATWG.HTML.Text("outer end")
            }

            let rendered = try String(outerGroup)
            #expect(rendered == "outer startinner1inner2outer end")
        }

        @Test
        func `Group with conditionals`() throws {
            struct TestHTML: WHATWG.HTML.View {
                let showFirst = true
                let showSecond = false

                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Group {
                        if showFirst {
                            WHATWG.HTML.Text("first")
                        }
                        if showSecond {
                            WHATWG.HTML.Text("second")
                        }
                        WHATWG.HTML.Text("always")
                    }
                }
            }

            let html = TestHTML()
            let rendered = try String(html)
            #expect(rendered == "firstalways")
        }

        @Test
        func `Group as transparent container`() throws {
            let element = tag("div") {
                WHATWG.HTML.Group {
                    tag("p") { WHATWG.HTML.Text("paragraph 1") }
                    tag("p") { WHATWG.HTML.Text("paragraph 2") }
                }
            }

            let rendered = try String(element)
            #expect(rendered.contains("<div>"))
            #expect(rendered.contains("<p>paragraph 1</p>"))
            #expect(rendered.contains("<p>paragraph 2</p>"))
            #expect(rendered.contains("</div>"))
            #expect(!rendered.contains("<group>") && !rendered.contains("</group>"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Group Snapshot Tests` {
            @Test
            func `Group transparent container snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            WHATWG.HTML.Group {
                                tag("h2") {
                                    WHATWG.HTML.Text("Section Title")
                                }
                                tag("p") {
                                    WHATWG.HTML.Text("First paragraph in the group.")
                                }
                                tag("p") {
                                    WHATWG.HTML.Text("Second paragraph in the group.")
                                }
                                tag("ul") {
                                    tag("li") {
                                        WHATWG.HTML.Text("List item 1")
                                    }
                                    tag("li") {
                                        WHATWG.HTML.Text("List item 2")
                                    }
                                }
                            }
                        }
                        .attribute("class", "content-wrapper")
                    }
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div class="content-wrapper">
                          <h2>Section Title
                          </h2>
                          <p>First paragraph in the group.
                          </p>
                          <p>Second paragraph in the group.
                          </p>
                          <ul>
                            <li>List item 1
                            </li>
                            <li>List item 2
                            </li>
                          </ul>
                        </div>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
