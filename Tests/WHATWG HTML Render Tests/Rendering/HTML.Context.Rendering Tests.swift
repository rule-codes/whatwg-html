#if Render
    import Byte
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `HTML.Render.Configuration Tests` {

        @Test
        func `Configuration.default properties`() {
            let config = WHATWG.HTML.Render.Configuration.default
            #expect(config.forceImportant == false)
            #expect(config.indentation.isEmpty)
            #expect(config.newline.isEmpty)
            #expect(config.reservedCapacity == 1024)
        }

        @Test
        func `Configuration.pretty properties`() {
            let config = WHATWG.HTML.Render.Configuration.pretty
            #expect(config.forceImportant == false)
            #expect(config.indentation == [.ascii.space, .ascii.space])
            #expect(config.newline == [.ascii.lf])
            #expect(config.reservedCapacity == 2048)
        }

        @Test
        func `Configuration.email properties`() {
            let config = WHATWG.HTML.Render.Configuration.email
            #expect(config.forceImportant == true)
            #expect(config.indentation == [.ascii.space])
            #expect(config.newline == [.ascii.lf])
            #expect(config.reservedCapacity == 2048)
        }

        @Test
        func `Configuration.optimized properties`() {
            let config = WHATWG.HTML.Render.Configuration.optimized
            #expect(config.forceImportant == false)
            #expect(config.indentation.isEmpty)
            #expect(config.newline.isEmpty)
            #expect(config.reservedCapacity == 4096)
        }

        @Test
        func `Configuration custom initialization`() {
            let config = WHATWG.HTML.Render.Configuration(
                forceImportant: true,
                indentation: [.ascii.htab],
                newline: [.ascii.cr, .ascii.lf],
                reservedCapacity: 8192
            )

            #expect(config.forceImportant == true)
            #expect(config.indentation == [.ascii.htab] as [Byte])
            #expect(config.newline == [.ascii.cr, .ascii.lf] as [Byte])
            #expect(config.reservedCapacity == 8192)
        }

        @Test
        func `Configuration TaskLocal current defaults to default`() {
            let current = WHATWG.HTML.Render.Configuration.current
            let defaultConfig = WHATWG.HTML.Render.Configuration.default
            #expect(current.forceImportant == defaultConfig.forceImportant)
            #expect(current.indentation == defaultConfig.indentation)
            #expect(current.newline == defaultConfig.newline)
            #expect(current.reservedCapacity == defaultConfig.reservedCapacity)
        }

        @Test
        func `Configuration TaskLocal withValue scoped`() throws {

            #expect(WHATWG.HTML.Render.Configuration.current.forceImportant == false)

            WHATWG.HTML.Render.Configuration.$current.withValue(.email) {

                #expect(WHATWG.HTML.Render.Configuration.current.forceImportant == true)
            }

            #expect(WHATWG.HTML.Render.Configuration.current.forceImportant == false)
        }

        @Test
        func `Configuration TaskLocal affects rendering`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            .inline(style: "color", "red")

            let defaultRendered = try String(WHATWG.HTML.Document { html })
            #expect(defaultRendered.contains("color:red}"))
            #expect(!defaultRendered.contains("!important"))

            let emailRendered: String = try WHATWG.HTML.Render.Configuration.$current.withValue(.email) {
                try String(WHATWG.HTML.Document { html })
            }
            #expect(emailRendered.contains("!important"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `Configuration is Sendable`() async {
            let config = WHATWG.HTML.Render.Configuration.pretty

            let result = await Task {
                config.reservedCapacity
            }.value

            #expect(result == 2048)
        }

        @Test
        func `Configuration.default produces minified output`() throws {
            let html = tag("div") {
                tag("p") {
                    WHATWG.HTML.Text("Hello")
                }
            }

            let rendered = try String(html)

            #expect(!rendered.contains("\n\n"))
        }

        @Test
        func `Configuration.pretty produces formatted output`() throws {
            let html = tag("div") {
                tag("p") {
                    WHATWG.HTML.Text("Hello")
                }
            }

            let rendered: String = try WHATWG.HTML.Render.Configuration.$current.withValue(.pretty) {
                try String(html)
            }

            #expect(rendered.contains("\n"))
        }

        @Test
        func `Configuration.email adds important to styles`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            .inline(style: "color", "blue")

            let rendered: String = try WHATWG.HTML.Render.Configuration.$current.withValue(.email) {
                try String(WHATWG.HTML.Document { html })
            }

            #expect(rendered.contains("!important"))
        }
    }

    extension `Snapshot Tests` {
        @Suite
        struct `HTMLContext Rendering Snapshot Tests` {
            @Test
            func `Configuration.pretty rendering snapshot`() {
                WHATWG.HTML.Render.Configuration.$current.withValue(.pretty) {
                    snapshot(as: .html) {
                        WHATWG.HTML.Document {
                            tag("main") {
                                tag("h1") {
                                    WHATWG.HTML.Text("Pretty Printed")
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
                            <main>
                              <h1>Pretty Printed
                              </h1>
                            </main>
                          </body>
                        </html>
                        """
                    }
                }
            }
        }
    }
#endif
