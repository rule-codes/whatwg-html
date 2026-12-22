#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTML.Text Tests` {

        @Test
        func `HTML.Text basic initialization`() throws {
            let text = WHATWG.HTML.Text("Hello, World!")
            let rendered = try String(text)
            #expect(rendered == "Hello, World!")
        }

        @Test
        func `HTML.Text empty string`() throws {
            let text = WHATWG.HTML.Text("")
            let rendered = try String(text)
            #expect(rendered.isEmpty)
        }

        @Test
        func `HTML.Text string literal initialization`() throws {
            let text: WHATWG.HTML.Text = "Hello from literal"
            let rendered = try String(text)
            #expect(rendered == "Hello from literal")
        }

        @Test
        func `HTML.Text string interpolation`() throws {
            let name = "World"
            let text: WHATWG.HTML.Text = "Hello, \(name)!"
            let rendered = try String(text)
            #expect(rendered == "Hello, World!")
        }

        @Test
        func `HTML.Text escapes ampersand`() throws {
            let text = WHATWG.HTML.Text("Rock & Roll")
            let rendered = try String(text)
            #expect(rendered == "Rock &amp; Roll")
        }

        @Test
        func `HTML.Text escapes less than`() throws {
            let text = WHATWG.HTML.Text("a < b")
            let rendered = try String(text)
            #expect(rendered == "a &lt; b")
        }

        @Test
        func `HTML.Text escapes greater than`() throws {
            let text = WHATWG.HTML.Text("a > b")
            let rendered = try String(text)
            #expect(rendered == "a &gt; b")
        }

        @Test
        func `HTML.Text escapes multiple special characters`() throws {
            let text = WHATWG.HTML.Text("<script>alert('XSS');</script>")
            let rendered = try String(text)
            #expect(rendered == "&lt;script&gt;alert('XSS');&lt;/script&gt;")
        }

        @Test
        func `HTML.Text preserves quotes - not escaped in text content`() throws {
            let text = WHATWG.HTML.Text("He said \"Hello\"")
            let rendered = try String(text)
            #expect(rendered == "He said \"Hello\"")
        }

        @Test
        func `HTML.Text preserves single quotes`() throws {
            let text = WHATWG.HTML.Text("It's working")
            let rendered = try String(text)
            #expect(rendered == "It's working")
        }

        @Test
        func `HTML.Text concatenation with + operator`() throws {
            let hello = WHATWG.HTML.Text("Hello, ")
            let world = WHATWG.HTML.Text("World!")
            let combined = hello + world
            let rendered = try String(combined)
            #expect(rendered == "Hello, World!")
        }

        @Test
        func `HTML.Text concatenation preserves escaping`() throws {
            let left = WHATWG.HTML.Text("A & B")
            let right = WHATWG.HTML.Text(" < C")
            let combined = left + right
            let rendered = try String(combined)
            #expect(rendered == "A &amp; B &lt; C")
        }

        @Test
        func `HTML.Text preserves Unicode characters`() throws {
            let text = WHATWG.HTML.Text("Hello, 世界! 🌍")
            let rendered = try String(text)
            #expect(rendered == "Hello, 世界! 🌍")
        }

        @Test
        func `HTML.Text preserves emoji`() throws {
            let text = WHATWG.HTML.Text("👍🏽 Great job!")
            let rendered = try String(text)
            #expect(rendered == "👍🏽 Great job!")
        }

        @Test
        func `HTML.Text with newlines`() throws {
            let text = WHATWG.HTML.Text("Line 1\nLine 2\nLine 3")
            let rendered = try String(text)
            #expect(rendered == "Line 1\nLine 2\nLine 3")
        }

        @Test
        func `HTML.Text with tabs`() throws {
            let text = WHATWG.HTML.Text("Col1\tCol2\tCol3")
            let rendered = try String(text)
            #expect(rendered == "Col1\tCol2\tCol3")
        }

        @Test
        func `HTML.Text in document context`() throws {
            let document = WHATWG.HTML.Document {
                tag("p") {
                    WHATWG.HTML.Text("This is & that")
                }
            }
            let rendered = try String(document)
            #expect(rendered.contains("This is &amp; that"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `HTMLText Snapshot Tests` {
            @Test
            func `HTML.Text basic rendering snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("div") {
                            tag("h1") {
                                WHATWG.HTML.Text("Welcome & Hello")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("This is a paragraph with <special> characters & symbols.")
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
                        <div>
                          <h1>Welcome &amp; Hello
                          </h1>
                          <p>This is a paragraph with &lt;special&gt; characters &amp; symbols.
                          </p>
                        </div>
                      </body>
                    </html>
                    """
                }
            }

            @Test
            func `HTML.Text with various content types snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document {
                        tag("article") {
                            tag("h2") {
                                WHATWG.HTML.Text("Code Examples")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("In HTML, use &lt;tag&gt; syntax (shown escaped).")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("Copyright © 2025 - All rights reserved")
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
                          <h2>Code Examples
                          </h2>
                          <p>In HTML, use &amp;lt;tag&amp;gt; syntax (shown escaped).
                          </p>
                          <p>Copyright © 2025 - All rights reserved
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
