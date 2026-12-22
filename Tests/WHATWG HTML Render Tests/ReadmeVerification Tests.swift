#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    enum `ReadmeVerification Tests` {}

    extension `ReadmeVerification Tests` {
        @Suite
        struct `README Verification Tests` {
            @Suite struct Unit {}
            @Suite struct Integration {}
        }
    }

    extension `ReadmeVerification Tests`.`README Verification Tests`.Unit {

        @Test
        func `tag function`() throws {
            let element = tag("p") { "Paragraph text" }
            let html = try String(element)

            #expect(html.contains("Paragraph text"))
            #expect(html.contains("<p>"))
        }

        @Test
        func `String rendering`() throws {
            struct Simple: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("span") { "Test" }
                }
            }

            let html = try String(Simple())
            #expect(html.contains("Test"))
        }

        @Test
        func `bytes rendering`() {
            struct Simple: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("span") { "Test" }
                }
            }

            let bytes = ContiguousArray(Simple())
            #expect(!bytes.isEmpty)

            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("Test") == true)
        }

        @Test
        func `attribute method`() throws {
            let element = tag("a") { "Link" }
                .attribute("href", "https://example.com")
                .attribute("target", "_blank")

            let html = try String(element)
            #expect(html.contains("href=\"https://example.com\""))
            #expect(html.contains("target=\"_blank\""))
        }

        @Test
        func `inline style method`() throws {
            let element = tag("div") { "Styled" }
                .inline(style: "color", "red")
                .inline(style: "font-size", "16px")

            let html = try String(element)
            #expect(html.contains("Styled"))
        }

        @Test
        func `string interpolation in HTML content`() throws {
            struct Interpolated: WHATWG.HTML.View {
                let value: String
                var body: some WHATWG.HTML.View {
                    tag("p") { "Value: \(value)" }
                }
            }

            let html = try String(Interpolated(value: "test123"))
            #expect(html.contains("Value: test123"))
        }

        @Test
        func `HTML protocol conformance`() throws {
            struct CustomComponent: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("div") { "Content" }
                }
            }

            let component = CustomComponent()
            let html = try String(component)

            #expect(html.contains("Content"))
            #expect(html.contains("<div>"))
        }
    }

    extension `ReadmeVerification Tests`.`README Verification Tests`.Integration {

        @Test
        func `basic usage - Greeting component`() throws {
            struct Greeting: WHATWG.HTML.View {
                let name: String
                var body: some WHATWG.HTML.View {
                    tag("h1") { "Hello, \(name)!" }
                }
            }

            let greeting = Greeting(name: "World")
            let htmlString: String = try String(greeting)
            let htmlBytes: ContiguousArray = .init(greeting)

            #expect(htmlString.contains("Hello, World!"))
            #expect(htmlString.contains("<h1>"))
            #expect(!htmlBytes.isEmpty)
        }

        @Test
        func `Swift-HTML integration - PointFreeHTML APIs`() throws {
            struct StyledComponent: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        tag("a") { "Styled Heading" }
                            .attribute("href", "#")
                            .inline(style: "color", "blue")
                            .inline(style: "font-size", "24px")
                            .inline(style: "margin-bottom", "16px")
                    }
                }
            }

            let component = StyledComponent()
            let html = try String(component)

            #expect(html.contains("Styled Heading"))
            #expect(html.contains("href=\"#\""))
        }

        @Test
        func `server integration - Greeting route logic`() throws {
            let name = "TestUser"

            struct Greeting: WHATWG.HTML.View {
                let name: String
                var body: some WHATWG.HTML.View {
                    tag("h1") { "Hello, \(name)!" }
                }
            }

            let response = try String(Greeting(name: name))

            #expect(response.contains("Hello, TestUser!"))
            #expect(response.contains("<h1>"))
        }

        @Test
        func `HTMLBuilder result builder`() throws {
            struct MultiElement: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        tag("h1") { "Title" }
                        tag("p") { "Paragraph" }
                    }
                }
            }

            let html = try String(MultiElement())
            #expect(html.contains("Title"))
            #expect(html.contains("Paragraph"))
            #expect(html.contains("<h1>"))
            #expect(html.contains("<p>"))
        }

        @Test
        func `nested components`() throws {
            struct Inner: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("span") { "Inner" }
                }
            }

            struct Outer: WHATWG.HTML.View {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        Inner()
                    }
                }
            }

            let html = try String(Outer())
            #expect(html.contains("Inner"))
            #expect(html.contains("<div>"))
            #expect(html.contains("<span>"))
        }
    }
#endif
