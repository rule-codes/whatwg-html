#if Render
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Integration Tests` {

        @Test
        func `Complete page with head and body`() throws {
            let document = WHATWG.HTML.Document(
                head: {
                    tag("title") { WHATWG.HTML.Text("My Page") }
                    tag("meta").attribute("charset", "utf-8")
                    tag("meta")
                        .attribute("name", "viewport")
                        .attribute("content", "width=device-width, initial-scale=1")
                },
                body: {
                    tag("header") {
                        tag("nav") {
                            tag("a") { WHATWG.HTML.Text("Home") }.attribute("href", "/")
                            tag("a") { WHATWG.HTML.Text("About") }.attribute("href", "/about")
                        }
                    }
                    tag("main") {
                        tag("h1") { WHATWG.HTML.Text("Welcome") }
                        tag("p") { WHATWG.HTML.Text("This is the main content.") }
                    }
                    tag("footer") {
                        tag("p") { WHATWG.HTML.Text("© 2025") }
                    }
                }
            )

            let rendered = try String(document)

            #expect(rendered.contains("<!doctype html>"))
            #expect(rendered.contains("<title>My Page</title>"))
            #expect(rendered.contains("<header>"))
            #expect(rendered.contains("<nav>"))
            #expect(rendered.contains("<main>"))
            #expect(rendered.contains("<footer>"))
        }

        @Test
        func `Custom components compose correctly`() throws {
            struct Button: WHATWG.HTML.View {
                let label: String
                let action: String

                var body: some WHATWG.HTML.View {
                    tag("button") {
                        WHATWG.HTML.Text(label)
                    }
                    .attribute("onclick", action)
                    .attribute("class", "btn")
                }
            }

            struct Card: WHATWG.HTML.View {
                let title: String
                let content: String

                var body: some WHATWG.HTML.View {
                    tag("article") {
                        tag("h2") { WHATWG.HTML.Text(title) }
                        tag("p") { WHATWG.HTML.Text(content) }
                        Button(label: "Learn More", action: "handleClick()")
                    }
                    .attribute("class", "card")
                }
            }

            struct CardList: WHATWG.HTML.View {
                let cards: [(title: String, content: String)]

                var body: some WHATWG.HTML.View {
                    tag("section") {
                        for card in cards {
                            Card(title: card.title, content: card.content)
                        }
                    }
                }
            }

            let html = CardList(cards: [
                ("Card 1", "Content 1"),
                ("Card 2", "Content 2"),
                ("Card 3", "Content 3"),
            ])

            let rendered = try String(html)

            #expect(rendered.contains("<section>"))
            #expect(rendered.contains("Card 1"))
            #expect(rendered.contains("Card 2"))
            #expect(rendered.contains("Card 3"))
            #expect(rendered.contains("class=\"card\""))
            #expect(rendered.contains("class=\"btn\""))
        }

        @Test
        func `Responsive styles integration`() throws {
            let html = tag("div") {
                tag("p") { WHATWG.HTML.Text("Responsive text") }
            }
            .inline(style: "width", "100%")
            .inline(
                style: "width",
                "50%",
                atRule: .init(rawValue: "@media (min-width: 768px)"),
                selector: nil,
                pseudo: nil
            )
            .inline(
                style: "width",
                "33%",
                atRule: .init(rawValue: "@media (min-width: 1024px)"),
                selector: nil,
                pseudo: nil
            )

            let rendered = try String(WHATWG.HTML.Document { html })

            #expect(rendered.contains("width:100%"))
            #expect(rendered.contains("@media (min-width: 768px)"))
            #expect(rendered.contains("@media (min-width: 1024px)"))
        }

        @Test
        func `Pseudo-class styles integration`() throws {
            let html = tag("a") {
                WHATWG.HTML.Text("Hover me")
            }
            .attribute("href", "#")
            .inline(style: "color", "blue")
            .inline(style: "color", "red", pseudo: .hover)
            .inline(style: "text-decoration", "underline", pseudo: .hover)

            let rendered = try String(WHATWG.HTML.Document { html })

            #expect(rendered.contains("color:blue"))
            #expect(rendered.contains(":hover"))
        }

        @Test
        func `Complete form rendering`() throws {
            let html = tag("form") {
                tag("div") {
                    tag("label") { WHATWG.HTML.Text("Name") }.attribute("for", "name")
                    tag("input")
                        .attribute("type", "text")
                        .attribute("id", "name")
                        .attribute("name", "name")
                        .attribute("required", "required")
                }
                tag("div") {
                    tag("label") { WHATWG.HTML.Text("Email") }.attribute("for", "email")
                    tag("input")
                        .attribute("type", "email")
                        .attribute("id", "email")
                        .attribute("name", "email")
                }
                tag("div") {
                    tag("label") { WHATWG.HTML.Text("Message") }.attribute("for", "message")
                    tag("textarea")
                        .attribute("id", "message")
                        .attribute("name", "message")
                        .attribute("rows", "5")
                }
                tag("button") { WHATWG.HTML.Text("Submit") }
                    .attribute("type", "submit")
            }
            .attribute("method", "post")
            .attribute("action", "/submit")

            let rendered = try String(html)

            #expect(rendered.contains("<form"))
            #expect(rendered.contains("method=\"post\""))
            #expect(rendered.contains("<input"))
            #expect(rendered.contains("type=\"text\""))
            #expect(rendered.contains("type=\"email\""))
            #expect(rendered.contains("<textarea"))
            #expect(rendered.contains("<button"))
        }

        @Test
        func `Data table rendering`() throws {
            struct Row {
                let name: String
                let value: Int
            }

            let data = [
                Row(name: "Alpha", value: 100),
                Row(name: "Beta", value: 200),
                Row(name: "Gamma", value: 300),
            ]

            let html = tag("table") {
                tag("thead") {
                    tag("tr") {
                        tag("th") { WHATWG.HTML.Text("Name") }
                        tag("th") { WHATWG.HTML.Text("Value") }
                    }
                }
                tag("tbody") {
                    for row in data {
                        tag("tr") {
                            tag("td") { WHATWG.HTML.Text(row.name) }
                            tag("td") { WHATWG.HTML.Text(String(row.value)) }
                        }
                    }
                }
            }
            .attribute("class", "data-table")

            let rendered = try String(html)

            #expect(rendered.contains("<table"))
            #expect(rendered.contains("<thead>"))
            #expect(rendered.contains("<tbody>"))
            #expect(rendered.contains("Alpha"))
            #expect(rendered.contains("200"))
        }

        @Test
        func `Conditional components`() throws {
            struct UserProfile: WHATWG.HTML.View {
                let user: (name: String, isAdmin: Bool)?

                var body: some WHATWG.HTML.View {
                    tag("div") {
                        if let user {
                            tag("h1") { WHATWG.HTML.Text("Welcome, \(user.name)") }
                            if user.isAdmin {
                                tag("span") { WHATWG.HTML.Text("Admin") }
                                    .attribute("class", "badge")
                            }
                        } else {
                            tag("p") { WHATWG.HTML.Text("Please log in") }
                        }
                    }
                }
            }

            let loggedIn = try String(UserProfile(user: ("Alice", true)))
            let guest = try String(UserProfile(user: nil))

            #expect(loggedIn.contains("Welcome, Alice"))
            #expect(loggedIn.contains("Admin"))
            #expect(guest.contains("Please log in"))
            #expect(!guest.contains("Welcome"))
        }

        @Test
        func `Raw HTML within structured content`() throws {
            let html = tag("div") {
                tag("h1") { WHATWG.HTML.Text("Title") }
                WHATWG.HTML.Raw("<hr>")
                tag("p") { WHATWG.HTML.Text("Content after raw") }
                WHATWG.HTML.Raw("<!-- This is a comment -->")
            }

            let rendered = try String(html)

            #expect(rendered.contains("<hr>"))
            #expect(rendered.contains("<!-- This is a comment -->"))
            #expect(rendered.contains("<h1>Title</h1>"))
        }

        @Test
        func `AnyHTML in heterogeneous collection`() throws {
            let components: [WHATWG.HTML.Erased] = [
                WHATWG.HTML.Erased(tag("h1") { WHATWG.HTML.Text("Header") }),
                WHATWG.HTML.Erased(tag("p") { WHATWG.HTML.Text("Paragraph") }),
                WHATWG.HTML.Erased(
                    tag("ul") {
                        tag("li") { WHATWG.HTML.Text("Item") }
                    }
                ),
            ]

            let html = tag("div") {
                for component in components {
                    component
                }
            }

            let rendered = try String(html)

            #expect(rendered.contains("<h1>"))
            #expect(rendered.contains("<p>"))
            #expect(rendered.contains("<ul>"))
        }

        @Test
        func `Email configuration applies to full document`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    tag("p") { WHATWG.HTML.Text("Email content") }
                        .inline(style: "color", "black")
                }
                .inline(style: "max-width", "600px")
            }

            let rendered: String = try WHATWG.HTML.Render.Configuration.$current.withValue(.email) {
                try String(document)
            }

            #expect(rendered.contains("!important"))
        }

        @Test
        func `Pretty configuration produces formatted output`() throws {
            let document = WHATWG.HTML.Document {
                tag("div") {
                    tag("p") { WHATWG.HTML.Text("Pretty printed") }
                }
            }

            let rendered: String = try WHATWG.HTML.Render.Configuration.$current.withValue(.pretty) {
                try String(document)
            }

            #expect(rendered.contains("\n"))
        }

        @Test
        func `Array with identifiable data`() throws {
            struct Item: Identifiable {
                let id: Int
                let name: String
            }

            let items = [
                Item(id: 1, name: "First"),
                Item(id: 2, name: "Second"),
                Item(id: 3, name: "Third"),
            ]

            let html = tag("ul") {
                items.map { item in
                    tag("li") { WHATWG.HTML.Text(item.name) }
                        .attribute("data-id", String(item.id))
                }
            }

            let rendered = try String(html)

            #expect(rendered.contains("data-id=\"1\""))
            #expect(rendered.contains("data-id=\"2\""))
            #expect(rendered.contains("First"))
            #expect(rendered.contains("Second"))
        }

        @Test
        func `Group flattens nested content`() throws {
            let html = tag("div") {
                WHATWG.HTML.Group {
                    WHATWG.HTML.Group {
                        tag("span") { WHATWG.HTML.Text("Deeply") }
                    }
                    WHATWG.HTML.Group {
                        tag("span") { WHATWG.HTML.Text("Nested") }
                    }
                }
            }

            let rendered = try String(html)

            #expect(rendered.contains("Deeply"))
            #expect(rendered.contains("Nested"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `Integration Snapshot Tests` {
            @Test
            func `Full page integration snapshot`() {
                snapshot(as: .html) {
                    WHATWG.HTML.Document(
                        head: {
                            tag("title") { WHATWG.HTML.Text("Integration Test") }
                        },
                        body: {
                            tag("header") {
                                tag("h1") { WHATWG.HTML.Text("Welcome") }
                            }
                            tag("main") {
                                tag("article") {
                                    tag("h2") { WHATWG.HTML.Text("Article Title") }
                                    tag("p") { WHATWG.HTML.Text("Article content here.") }
                                }
                            }
                            tag("footer") {
                                WHATWG.HTML.Text("Footer")
                            }
                        }
                    )
                } matches: {
                    """
                    <!doctype html>
                    <html>
                      <head>
                        <title>Integration Test
                        </title>
                      </head>
                      <body>
                        <header>
                          <h1>Welcome
                          </h1>
                        </header>
                        <main>
                          <article>
                            <h2>Article Title
                            </h2>
                            <p>Article content here.
                            </p>
                          </article>
                        </main>
                        <footer>Footer
                        </footer>
                      </body>
                    </html>
                    """
                }
            }
        }
    }
#endif
