#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    enum `String Tests` {}

    extension `String Tests` {
        @Suite
        struct `String Extensions Tests` {
            @Suite struct Unit {}
            @Suite struct `Edge Case` {}
            @Suite struct Integration {}
        }
    }

    extension `String Tests`.`String Extensions Tests`.Unit {

        @Test
        func `String from HTML text`() throws {
            let text = WHATWG.HTML.Text("simple text")
            let string = try String(text)
            #expect(string == "simple text")
        }

        @Test
        func `String conversion does not throw`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("content")
            }

            let result = try String(element)
            #expect(result.contains("content"))
        }
    }

    extension `String Tests`.`String Extensions Tests`.`Edge Case` {

        @Test
        func `String from empty HTML`() throws {
            let empty = WHATWG.HTML.Empty()
            let string = try String(empty)
            #expect(string.isEmpty)
        }
    }

    extension `String Tests`.`String Extensions Tests`.Integration {

        @Test
        func `String from HTML element`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("test content")
            }

            let string = try String(WHATWG.HTML.Document { element })
            #expect(string.contains("<div>"))
            #expect(string.contains("test content"))
            #expect(string.contains("</div>"))
        }

        @Test
        func `String from complex HTML structure`() throws {
            let html = tag("article") {
                tag("header") {
                    tag("h1") {
                        WHATWG.HTML.Text("Article Title")
                    }
                }
                tag("section") {
                    tag("p") {
                        WHATWG.HTML.Text("Paragraph content")
                    }
                }
            }

            let string = try String(WHATWG.HTML.Document { html })
            #expect(string.contains("<article>"))
            #expect(string.contains("<h1>Article Title</h1>"))
            #expect(string.contains("<p>Paragraph content</p>"))
            #expect(string.contains("</article>"))
        }

        @Test
        func `String from HTML with attributes`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("content")
            }
            .attribute("class", "test-class")
            .attribute("id", "test-id")

            let string = try String(WHATWG.HTML.Document { element })
            #expect(string.contains("class=\"test-class\""))
            #expect(string.contains("id=\"test-id\""))
            #expect(string.contains("content"))
        }
    }
#endif
