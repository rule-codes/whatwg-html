#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Document Tests` {
        @Test func `a document of a body alone has an empty head`() throws {
            let html = try String(WHATWG.HTML.Document { tag("main") { "Main" } })
            #expect(html == "<!doctype html><html><head></head><body><main>Main</main></body></html>")
        }

        @Test func `the body form places head and body`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("main") { "Main" }
                } head: {
                    tag("title") { "Title" }
                }
            )
            #expect(html == "<!doctype html><html><head><title>Title</title></head><body><main>Main</main></body></html>")
        }

        @Test func `the head first form places head and body`() throws {
            let html = try String(
                WHATWG.HTML.Document(
                    head: {
                        tag("title") { "Title" }
                        tag("meta").attribute("charset", "utf-8")
                    },
                    body: { tag("p") { "© 2025" }.attribute("id", "p") }
                )
            )
            #expect(html == #"<!doctype html><html><head><title>Title</title><meta charset="utf-8"></head><body><p id="p">© 2025</p></body></html>"#)
        }

        @Test func `an empty head and body leave both elements empty`() throws {
            let html = try String(WHATWG.HTML.Document(head: { WHATWG.HTML.Empty() }, body: { WHATWG.HTML.Empty() }))
            #expect(html == "<!doctype html><html><head></head><body></body></html>")
        }

        @Test func `styles of the body are collected into the head`() throws {
            let html = try String(
                WHATWG.HTML.Document {
                    tag("div") { "a" }.inline(style: "color", "red")
                    tag("span") { "b" }.inline(style: "color", "blue")
                }
            )
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:red}.color-1{color:blue}</style></head><body><div class="color-0">a</div><span class="color-1">b</span></body></html>"#)
        }

        @Test func `pretty printing puts each block on its own line`() throws {
            let document = WHATWG.HTML.Document {
                tag("main") {
                    tag("h1") { "Title" }
                    tag("p") {
                        "Before "
                        tag("strong") { "bold" }
                        "."
                    }
                }
            }
            let html = try String(document, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <main>
                          <h1>Title
                          </h1>
                          <p>Before <strong>bold</strong>.
                          </p>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `AnyHTML type erasure, pretty printed`() throws {
            let h1 = tag("h1") { WHATWG.HTML.Text("Title") }
            let p1 = tag("p") { WHATWG.HTML.Text("First paragraph") }
            let p2 = tag("p") { WHATWG.HTML.Text("Second paragraph") }
            let elements: [WHATWG.HTML.Erased] = [
                .init(h1),
                .init(p1),
                .init(p2),
            ]

            let view = {
                WHATWG.HTML.Document {
                    tag("article") {
                        for element in elements {
                            element
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <article>
                          <h1>Title
                          </h1>
                          <p>First paragraph
                          </p>
                          <p>Second paragraph
                          </p>
                        </article>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Doctype in complete document, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `Full document, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document(
                    head: {
                        tag("title") {
                            WHATWG.HTML.Text("Test Page")
                        }
                        tag("meta")
                            .attribute("charset", "utf-8")
                    },
                    body: {
                        tag("main") {
                            tag("h1") {
                                WHATWG.HTML.Text("Hello, World!")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("This is a test document.")
                            }
                        }
                    }
                )
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <title>Test Page
                        </title>
                        <meta charset="utf-8">
                      </head>
                      <body>
                        <main>
                          <h1>Hello, World!
                          </h1>
                          <p>This is a test document.
                          </p>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Complex edge case, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {

                        WHATWG.HTML.Empty()

                        WHATWG.HTML.Text("  ")

                        tag("span") {
                            tag("strong") {
                                WHATWG.HTML.Text("Nested")
                            }
                        }

                        if true {
                            WHATWG.HTML.Text("Shown")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div>  <span><strong>Nested</strong></span>Shown
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Context stylesheet rendering, pretty printed`() throws {

            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("Styled content")
                    }
                    .inline(style: "color", "red")
                    .inline(style: "padding", "10px")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .padding-0{padding:10px}
                          .color-1{color:red}
                        </style>
                      </head>
                      <body>
                        <div class="padding-0 color-1">Styled content
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Configuration.pretty rendering, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("main") {
                        tag("h1") {
                            WHATWG.HTML.Text("Pretty Printed")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <main>
                          <h1>Pretty Printed
                          </h1>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Document complete structure, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `HTML.Document minimal, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    WHATWG.HTML.Text("Hello")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>Hello
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Element basic structure, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("Hello, World!")
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div>Hello, World!
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Element with attributes, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("Content with attributes")
                    }
                    .attribute("class", "container")
                    .attribute("id", "main-div")
                    .attribute("data-testid", "test-element")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div class="container" id="main-div" data-testid="test-element">Content with attributes
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Element nested structure, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("article") {
                        tag("header") {
                            tag("h1") {
                                WHATWG.HTML.Text("Article Title")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("By Author Name")
                            }
                        }
                        tag("section") {
                            tag("p") {
                                WHATWG.HTML.Text("This is the first paragraph of the article.")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("This is the second paragraph with more content.")
                            }
                        }
                        tag("footer") {
                            WHATWG.HTML.Text("Published on January 1, 2025")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <article>
                          <header>
                            <h1>Article Title
                            </h1>
                            <p>By Author Name
                            </p>
                          </header>
                          <section>
                            <p>This is the first paragraph of the article.
                            </p>
                            <p>This is the second paragraph with more content.
                            </p>
                          </section>
                          <footer>Published on January 1, 2025
                          </footer>
                        </article>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Element with mixed content, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("Text before ")
                        tag("strong") {
                            WHATWG.HTML.Text("bold text")
                        }
                        WHATWG.HTML.Text(" and text after ")
                        tag("em") {
                            WHATWG.HTML.Text("italic text")
                        }
                        WHATWG.HTML.Text(".")
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div>Text before <strong>bold text</strong> and text after <em>italic text</em>.
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Attribute escaping - no escaping needed, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("input")
                        .attribute("type", "text")
                        .attribute("name", "username")
                        .attribute("placeholder", "Enter your name")
                        .attribute("id", "user-input-123")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body><input type="text" name="username" placeholder="Enter your name" id="user-input-123">
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Attribute escaping - with escaping, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div")
                        .attribute("data-message", "Say \"Hello\" & 'Goodbye'")
                        .attribute("data-condition", "x < 10 && y > 5")
                        .attribute("id", "no-escape-needed")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div data-message="Say &quot;Hello&quot; &amp; &#39;Goodbye&#39;" data-condition="x &lt; 10 &amp;&amp; y &gt; 5" id="no-escape-needed">
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Empty in conditional content, pretty printed`() throws {
            let showContent = false
            let showAlternate = true

            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `Empty mixed with content, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `Group transparent container, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `HTML.Raw embedded content, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("h1") {
                            WHATWG.HTML.Text("Blog Post")
                        }

                        tag("div") {
                            WHATWG.HTML.Raw(
                                """
                                <p>This content includes <strong>pre-formatted HTML</strong> that should render as-is.</p>
                                <blockquote cite="https://example.com">
                                    <p>This is a quote with <em>emphasis</em> and a citation.</p>
                                </blockquote>
                                """
                            )
                        }
                        .attribute("class", "raw-content")

                        tag("p") {
                            WHATWG.HTML.Text("This is regular text that will be escaped.")
                        }
                    }
                    .attribute("class", "blog-post")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div class="blog-post">
                          <h1>Blog Post
                          </h1>
                          <div class="raw-content"><p>This content includes <strong>pre-formatted HTML</strong> that should render as-is.</p>
                    <blockquote cite="https://example.com">
                        <p>This is a quote with <em>emphasis</em> and a citation.</p>
                    </blockquote>
                          </div>
                          <p>This is regular text that will be escaped.
                          </p>
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Raw with scripts and styles, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("h2") {
                            WHATWG.HTML.Text("Interactive Content")
                        }

                        WHATWG.HTML.Raw(
                            """
                            <div id="interactive-widget">
                                <p>Click the button below:</p>
                                <button onclick="alert('Hello!')">Click Me</button>
                            </div>
                            <style>
                                #interactive-widget {
                                    border: 2px solid #007bff;
                                    padding: 20px;
                                    border-radius: 8px;
                                }
                                #interactive-widget button {
                                    background: #007bff;
                                    color: white;
                                    border: none;
                                    padding: 10px 20px;
                                    border-radius: 4px;
                                }
                            </style>
                            """
                        )

                        tag("p") {
                            WHATWG.HTML.Text("The above widget was inserted as raw HTML.")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div>
                          <h2>Interactive Content
                          </h2><div id="interactive-widget">
                        <p>Click the button below:</p>
                        <button onclick="alert('Hello!')">Click Me</button>
                    </div>
                    <style>
                        #interactive-widget {
                            border: 2px solid #007bff;
                            padding: 20px;
                            border-radius: 8px;
                        }
                        #interactive-widget button {
                            background: #007bff;
                            color: white;
                            border: none;
                            padding: 10px 20px;
                            border-radius: 4px;
                        }
                    </style>
                          <p>The above widget was inserted as raw HTML.
                          </p>
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Tag semantic structure, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("main") {
                        tag("header") {
                            tag("nav") {
                                tag("h1") {
                                    "Site Navigation"
                                }
                                tag("ul") {
                                    tag("li") {
                                        tag("a") {
                                            "Home"
                                        }
                                    }
                                    tag("li") {
                                        tag("a") {
                                            "About"
                                        }
                                    }
                                }
                            }
                        }

                        tag("section") {
                            tag("h2") {
                                "Main Content"
                            }
                            tag("p") {
                                "This demonstrates semantic HTML structure using HTML.Tag components."
                            }
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <main>
                          <header>
                            <nav>
                              <h1>Site Navigation
                              </h1>
                              <ul>
                                <li><a>Home</a>
                                </li>
                                <li><a>About</a>
                                </li>
                              </ul>
                            </nav>
                          </header>
                          <section>
                            <h2>Main Content
                            </h2>
                            <p>This demonstrates semantic HTML structure using HTML.Tag components.
                            </p>
                          </section>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTMLVoidTag form elements, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("form") {
                        tag("fieldset") {
                            tag("legend") {
                                "Contact Information"
                            }

                            tag("input")
                                .attribute("type", "text")
                                .attribute("name", "name")
                                .attribute("placeholder", "Your Name")

                            tag("br")

                            tag("input")
                                .attribute("type", "email")
                                .attribute("name", "email")
                                .attribute("placeholder", "Your Email")

                            tag("hr")

                            tag("button") {
                                WHATWG.HTML.Text("Submit Form")
                            }
                            .attribute("type", "submit")
                        }
                    }
                    .attribute("method", "post")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <form method="post">
                          <fieldset>
                            <legend>Contact Information
                            </legend><input type="text" name="name" placeholder="Your Name"><br><input type="email" name="email" placeholder="Your Email">
                            <hr><button type="submit">Submit Form</button>
                          </fieldset>
                        </form>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Tag.Text in form, pretty printed`() throws {
            let option = tag("option")
            let label = tag("label")

            let view = {
                WHATWG.HTML.Document {
                    tag("form") {
                        tag("div") {
                            label { "Country:" }
                                .attribute("for", "country")
                            tag("select") {
                                option { "USA" }.attribute("value", "us")
                                option { "UK" }.attribute("value", "uk")
                                option { "Canada" }.attribute("value", "ca")
                            }
                            .attribute("id", "country")
                            .attribute("name", "country")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <form>
                          <div><label for="country">Country:</label><select id="country" name="country">
                            <option value="us">USA
                            </option>
                            <option value="uk">UK
                            </option>
                            <option value="ca">Canada
                            </option></select>
                          </div>
                        </form>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML.Text basic rendering, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `HTML.Text with various content types, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `HTMLVoidTag form elements 2, pretty printed`() throws {
            let input = tag("input")
            let br = tag("br")

            let view = {
                WHATWG.HTML.Document {
                    tag("form") {
                        tag("fieldset") {
                            tag("legend") { WHATWG.HTML.Text("Contact Form") }
                            tag("label") { WHATWG.HTML.Text("Name:") }
                            br
                            input
                                .attribute("type", "text")
                                .attribute("name", "name")
                            br
                            br
                            tag("label") { WHATWG.HTML.Text("Email:") }
                            br
                            input
                                .attribute("type", "email")
                                .attribute("name", "email")
                        }
                    }
                    .attribute("method", "post")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <form method="post">
                          <fieldset>
                            <legend>Contact Form
                            </legend><label>Name:</label><br><input type="text" name="name"><br><br><label>Email:</label><br><input type="email" name="email">
                          </fieldset>
                        </form>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Full page integration, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `Optional content, pretty printed`() throws {
            struct OptionalList: WHATWG.HTML.View {
                let items: [String?]

                var body: some WHATWG.HTML.View {
                    tag("ul") {
                        for item in items {
                            if let text = item {
                                tag("li") {
                                    WHATWG.HTML.Text(text)
                                }
                            }
                        }
                    }
                }
            }

            let view = {
                WHATWG.HTML.Document {
                    OptionalList(items: ["First", nil, "Third", "Fourth", nil])
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <ul>
                          <li>First
                          </li>
                          <li>Third
                          </li>
                          <li>Fourth
                          </li>
                        </ul>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML align-content with prefix renders properly, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div")
                        .inline(style: "align-content", "space-between", pseudo: .after)
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .align-content-0::after{align-content:space-between}
                        </style>
                      </head>
                      <body>
                        <div class="align-content-0">
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `HTML align-content with prefix renders properly 2, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div")
                        .inline(style: "align-content", "space-between", selector: "my-component")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          my-component .align-content-0{align-content:space-between}
                        </style>
                      </head>
                      <body>
                        <div class="align-content-0">
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Multilingual page, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("article") {
                        tag("h1") { WHATWG.HTML.Text("Welcome 欢迎 مرحبا") }
                        tag("p") { WHATWG.HTML.Text("This is English.") }
                        tag("p") { WHATWG.HTML.Text("これは日本語です。") }
                        tag("p") { WHATWG.HTML.Text("هذه اللغة العربية.") }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <article>
                          <h1>Welcome 欢迎 مرحبا
                          </h1>
                          <p>This is English.
                          </p>
                          <p>これは日本語です。
                          </p>
                          <p>هذه اللغة العربية.
                          </p>
                        </article>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Complete HTML document, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("main") {
                        tag("section") {
                            tag("h1") {
                                WHATWG.HTML.Text("Welcome to Our Site")
                            }
                            tag("p") {
                                WHATWG.HTML.Text("This is a complete HTML document with proper structure.")
                            }
                        }
                        tag("aside") {
                            tag("h2") {
                                WHATWG.HTML.Text("Sidebar")
                            }
                            tag("ul") {
                                tag("li") {
                                    WHATWG.HTML.Text("Link 1")
                                }
                                tag("li") {
                                    WHATWG.HTML.Text("Link 2")
                                }
                            }
                        }
                    }
                } head: {
                    tag("title") {
                        WHATWG.HTML.Text("My Website")
                    }
                    tag("meta")
                        .attribute("charset", "utf-8")
                    tag("meta")
                        .attribute("name", "viewport")
                        .attribute("content", "width=device-width, initial-scale=1")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <title>My Website
                        </title>
                        <meta charset="utf-8">
                        <meta name="viewport" content="width=device-width, initial-scale=1">
                      </head>
                      <body>
                        <main>
                          <section>
                            <h1>Welcome to Our Site
                            </h1>
                            <p>This is a complete HTML document with proper structure.
                            </p>
                          </section>
                          <aside>
                            <h2>Sidebar
                            </h2>
                            <ul>
                              <li>Link 1
                              </li>
                              <li>Link 2
                              </li>
                            </ul>
                          </aside>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `AtRule media - mobile styles, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        "Mobile content"
                    }
                    .inline(
                        style: "color",
                        "blue",
                        atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 768px)")
                    )
                    .inline(
                        style: "font-size",
                        "14px",
                        atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 768px)")
                    )
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media (max-width: 768px){
                            .font-size-0{font-size:14px}
                            .color-1{color:blue}
                          }
                        </style>
                      </head>
                      <body>
                        <div class="font-size-0 color-1">Mobile content
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `AtRule media - print styles, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        "Print content"
                    }
                    .inline(style: "display", "none", atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print"))
                    .inline(style: "color", "black", atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print"))
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media print{
                            .color-0{color:black}
                            .display-1{display:none}
                          }
                        </style>
                      </head>
                      <body>
                        <div class="color-0 display-1">Print content
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `AtRule media - mixed media queries, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("h1") { "Responsive Title" }
                            .inline(
                                style: "font-size",
                                "24px",
                                atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px)")
                            )
                            .inline(
                                style: "font-size",
                                "18px",
                                atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 767px)")
                            )

                        tag("p") { "This paragraph adapts to different screen sizes" }
                            .inline(
                                style: "margin",
                                "1rem",
                                atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (min-width: 768px)")
                            )
                            .inline(
                                style: "margin",
                                "0.5rem",
                                atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media (max-width: 767px)")
                            )
                            .inline(
                                style: "display",
                                "none",
                                atRule: WHATWG.HTML.Style.Rule.At(rawValue: "@media print")
                            )
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          @media (max-width: 767px){
                            .font-size-0{font-size:18px}
                            .margin-3{margin:0.5rem}
                          }
                          @media (min-width: 768px){
                            .font-size-1{font-size:24px}
                            .margin-4{margin:1rem}
                          }
                          @media print{
                            .display-2{display:none}
                          }
                        </style>
                      </head>
                      <body>
                        <div>
                          <h1 class="font-size-0 font-size-1">Responsive Title
                          </h1>
                          <p class="display-2 margin-3 margin-4">This paragraph adapts to different screen sizes
                          </p>
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `AtRule media - no media query, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        "Regular content without media queries"
                    }
                    .inline(style: "color", "red")
                    .inline(style: "padding", "1rem")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .padding-0{padding:1rem}
                          .color-1{color:red}
                        </style>
                      </head>
                      <body>
                        <div class="padding-0 color-1">Regular content without media queries
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `[Byte] document rendering, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("main") {
                        tag("h1") {
                            WHATWG.HTML.Text("Byte Array Test")
                        }
                        tag("p") {
                            WHATWG.HTML.Text("Testing [Byte] rendering path")
                        }
                    }
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <main>
                          <h1>Byte Array Test
                          </h1>
                          <p>Testing [Byte] rendering path
                          </p>
                        </main>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `_Array list rendering, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("ul") {
                        for item in ["Home", "About", "Contact"] {
                            tag("li") {
                                tag("a") {
                                    WHATWG.HTML.Text(item)
                                }
                                .attribute("href", "/\(item.lowercased())")
                            }
                        }
                    }
                    .attribute("class", "nav-menu")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <ul class="nav-menu">
                          <li><a href="/home">Home</a>
                          </li>
                          <li><a href="/about">About</a>
                          </li>
                          <li><a href="/contact">Contact</a>
                          </li>
                        </ul>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Form with various attributes, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("form") {
                        tag("div") {
                            tag("label") {
                                WHATWG.HTML.Text("Name:")
                            }
                            .attribute("for", "name")

                            tag("input")
                                .attribute("type", "text")
                                .attribute("id", "name")
                                .attribute("name", "name")
                                .attribute("placeholder", "Enter your name")
                                .attribute("required", "")
                        }
                        .attribute("class", "form-group")

                        tag("div") {
                            tag("label") {
                                WHATWG.HTML.Text("Email:")
                            }
                            .attribute("for", "email")

                            tag("input")
                                .attribute("type", "email")
                                .attribute("id", "email")
                                .attribute("name", "email")
                                .attribute("placeholder", "Enter your email")
                                .attribute("required", "")
                        }
                        .attribute("class", "form-group")

                        tag("button") {
                            WHATWG.HTML.Text("Submit")
                        }
                        .attribute("type", "submit")
                        .attribute("class", "btn-primary")
                    }
                    .attribute("method", "post")
                    .attribute("action", "/submit")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <form method="post" action="/submit">
                          <div class="form-group"><label for="name">Name:</label><input type="text" id="name" name="name" placeholder="Enter your name" required>
                          </div>
                          <div class="form-group"><label for="email">Email:</label><input type="email" id="email" name="email" placeholder="Enter your email" required>
                          </div><button type="submit" class="btn-primary">Submit</button>
                        </form>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Media attributes, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("img")
                            .attribute("src", "/images/hero.jpg")
                            .attribute("alt", "Hero image")
                            .attribute("width", "800")
                            .attribute("height", "600")
                            .attribute("loading", "lazy")

                        tag("video") {
                            tag("source")
                                .attribute("src", "/videos/demo.mp4")
                                .attribute("type", "video/mp4")
                            WHATWG.HTML.Text("Your browser does not support the video tag.")
                        }
                        .attribute("controls", "")
                        .attribute("width", "640")
                        .attribute("height", "480")
                        .attribute("poster", "/images/video-poster.jpg")
                    }
                    .attribute("class", "media-container")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <div class="media-container"><img src="/images/hero.jpg" alt="Hero image" width="800" height="600" loading="lazy"><video controls width="640" height="480" poster="/images/video-poster.jpg">
                          <source src="/videos/demo.mp4" type="video/mp4">Your browser does not support the video tag.</video>
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `_Conditional true branch, pretty printed`() throws {
            struct ConditionalPage: WHATWG.HTML.View {
                let isLoggedIn = true
                var body: some WHATWG.HTML.View {
                    tag("header") {
                        if isLoggedIn {
                            tag("nav") {
                                tag("span") {
                                    WHATWG.HTML.Text("Welcome, User!")
                                }
                                tag("a") {
                                    WHATWG.HTML.Text("Logout")
                                }
                                .attribute("href", "/logout")
                            }
                        } else {
                            tag("a") {
                                WHATWG.HTML.Text("Login")
                            }
                            .attribute("href", "/login")
                        }
                    }
                }
            }

            let view = {
                WHATWG.HTML.Document {
                    ConditionalPage()
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                      </head>
                      <body>
                        <header>
                          <nav><span>Welcome, User!</span><a href="/logout">Logout</a>
                          </nav>
                        </header>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `_Tuple page layout, pretty printed`() throws {
            let view = {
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
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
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
            )
        }

        @Test func `Basic inline style, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        WHATWG.HTML.Text("Styled content")
                    }
                    .inline(style: "color", "red")
                    .inline(style: "font-size", "18px")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .font-size-0{font-size:18px}
                          .color-1{color:red}
                        </style>
                      </head>
                      <body>
                        <div class="font-size-0 color-1">Styled content
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Complex styling, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("h1") {
                            WHATWG.HTML.Text("Welcome")
                        }
                        .inline(style: "color", "navy")
                        .inline(style: "font-family", "Arial, sans-serif")

                        tag("p") {
                            WHATWG.HTML.Text("This paragraph has styling.")
                        }
                        .inline(style: "color", "#333")
                        .inline(style: "padding", "10px")
                        .inline(style: "background-color", "#f5f5f5")
                    }
                    .attribute("class", "container")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .font-family-0{font-family:Arial, sans-serif}
                          .color-1{color:navy}
                          .background-color-2{background-color:#f5f5f5}
                          .padding-3{padding:10px}
                          .color-4{color:#333}
                        </style>
                      </head>
                      <body>
                        <div class="container">
                          <h1 class="font-family-0 color-1">Welcome
                          </h1>
                          <p class="background-color-2 padding-3 color-4">This paragraph has styling.
                          </p>
                        </div>
                      </body>
                    </html>
                    """
            )
        }

        @Test func `Style with attributes, pretty printed`() throws {
            let view = {
                WHATWG.HTML.Document {
                    tag("div") {
                        tag("a") {
                            WHATWG.HTML.Text("Styled link")
                        }
                        .attribute("href", "https://example.com")
                        .inline(style: "color", "#007bff")
                        .inline(style: "text-decoration", "none")
                    }
                    .inline(style: "padding", "20px")
                }
            }()
            let html = try String(view, configuration: .pretty)
            #expect(
                html == """
                    <!doctype html>
                    <html>
                      <head>
                        <style>
                          .padding-0{padding:20px}
                          .text-decoration-1{text-decoration:none}
                          .color-2{color:#007bff}
                        </style>
                      </head>
                      <body>
                        <div class="padding-0"><a class="text-decoration-1 color-2" href="https://example.com">Styled link</a>
                        </div>
                      </body>
                    </html>
                    """
            )
        }
    }
#endif
