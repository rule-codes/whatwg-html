#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite
    struct `CustomStringConvertible Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `CustomStringConvertible Tests`.Unit {

        @Test
        func `HTML type with CustomStringConvertible has description`() {
            struct DescribableHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        WHATWG.HTML.Text("Hello")
                    }
                }
            }

            let html = DescribableHTML()
            let description = html.description

            #expect(description.contains("<div>"))
            #expect(description.contains("Hello"))
        }

        @Test
        func `description matches rendered bytes`() {
            struct TestHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("span") {
                        WHATWG.HTML.Text("Test content")
                    }
                }
            }

            let html = TestHTML()
            let description = html.description
            let fromBytes = String(decoding: [Byte](html), as: UTF8.self)

            #expect(description == fromBytes)
        }

        @Test
        func `can use in string interpolation`() {
            struct SimpleHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("b") {
                        WHATWG.HTML.Text("bold")
                    }
                }
            }

            let html = SimpleHTML()
            let message = "The HTML is: \(html)"

            #expect(message.contains("<b>bold</b>"))
        }

        @Test
        func `can print to console`() {
            struct PrintableHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("p") {
                        WHATWG.HTML.Text("Printable")
                    }
                }
            }

            let html = PrintableHTML()
            let output = String(describing: html)

            #expect(output.contains("<p>"))
            #expect(output.contains("Printable"))
        }

        @Test
        func `HTML without CustomStringConvertible uses default description`() {
            struct PlainHTML: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        WHATWG.HTML.Text("Plain")
                    }
                }
            }

            let html = PlainHTML()
            let defaultDescription = String(describing: html)
            #expect(defaultDescription.contains("PlainHTML"))
        }
    }

    extension `CustomStringConvertible Tests`.`Edge Case` {

        @Test
        func `description with empty content`() {
            struct EmptyHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Empty()
                }
            }

            let html = EmptyHTML()
            #expect(html.description.isEmpty)
        }

        @Test
        func `description with Unicode content`() {
            struct UnicodeHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        WHATWG.HTML.Text("H\u{00E9}llo W\u{00F6}rld \u{65E5}\u{672C}\u{8A9E}")
                    }
                }
            }

            let html = UnicodeHTML()
            let description = html.description

            #expect(description.contains("H\u{00E9}llo"))
            #expect(description.contains("W\u{00F6}rld"))
            #expect(description.contains("\u{65E5}\u{672C}\u{8A9E}"))
        }

        @Test
        func `description escapes HTML entities`() {
            struct EscapingHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        WHATWG.HTML.Text("<script>alert('XSS')</script>")
                    }
                }
            }

            let html = EscapingHTML()
            let description = html.description

            #expect(description.contains("&lt;script&gt;"))
            #expect(!description.contains("<script>"))
        }
    }

    extension `CustomStringConvertible Tests`.Integration {

        @Test
        func `description with nested elements`() {
            struct NestedHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("ul") {
                        tag("li") { WHATWG.HTML.Text("Item 1") }
                        tag("li") { WHATWG.HTML.Text("Item 2") }
                    }
                }
            }

            let html = NestedHTML()
            let description = html.description

            #expect(description.contains("<ul>"))
            #expect(description.contains("<li>"))
            #expect(description.contains("Item 1"))
            #expect(description.contains("Item 2"))
        }

        @Test
        func `description with attributes`() {
            struct AttributedHTML: WHATWG.HTML.View, CustomStringConvertible {
                var body: some WHATWG.HTML.View {
                    tag("a") {
                        WHATWG.HTML.Text("Link")
                    }
                    .attribute("href", "https://example.com")
                }
            }

            let html = AttributedHTML()
            let description = html.description

            #expect(description.contains("href=\"https://example.com\""))
        }
    }
#endif
