#if Render
    import ASCII
    import Byte
    import WHATWG_HTML_Render
    import Renderer
    import Testing
    import WHATWG_HTML

    @Suite
    struct `Rendering Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `Rendering Tests`.Unit {

        @Test
        func `basic rendering`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("test content")
            }

            try WHATWG.HTML.Render.Configuration.$current.withValue(.default) {
                let rendered = try String(element)

                #expect(rendered.contains("<div>"))
                #expect(rendered.contains("test content"))
                #expect(rendered.contains("</div>"))
            }
        }

        @Test
        func `rendering with pretty configuration`() throws {
            let element = tag("div") {
                WHATWG.HTML.Text("content")
            }

            try WHATWG.HTML.Render.Configuration.$current.withValue(.pretty) {
                let rendered = try String(element)

                #expect(!rendered.isEmpty)
                #expect(rendered.contains("content"))
                #expect(rendered.contains("\n"))
            }
        }

        @Test
        func `rendering configuration options`() throws {
            let defaultConfig = WHATWG.HTML.Render.Configuration.default
            let prettyConfig = WHATWG.HTML.Render.Configuration.pretty
            let emailConfig = WHATWG.HTML.Render.Configuration.email

            #expect(defaultConfig.indentation == [])
            #expect(defaultConfig.newline == [])
            #expect(!defaultConfig.forceImportant)

            #expect(prettyConfig.indentation == [.ascii.space, .ascii.space])
            #expect(prettyConfig.newline == [.ascii.lf])
            #expect(!prettyConfig.forceImportant)

            #expect(emailConfig.forceImportant)
        }

        @Test
        func `stylesheet generation via context`() throws {
            var context = WHATWG.HTML.Context(.pretty)

            let style = WHATWG.HTML.Style.Rule(declaration: "color:red;font-size:16px")
            _ = context.register(style)

            let stylesheet = context.stylesheet
            #expect(stylesheet.contains("color:red"))
            #expect(stylesheet.contains("font-size:16px"))
        }

        @Test
        func `stylesheet emits at-rule groups in first-registration order`() {
            func registerAll(into context: inout WHATWG.HTML.Context) {
                _ = context.register(style: "color:#000", atRule: nil, selector: nil, pseudo: nil)
                _ = context.register(
                    style: "color:#fff",
                    atRule: "@media (prefers-color-scheme: dark)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:1rem",
                    atRule: "@media only screen and (min-width: 768px) and (max-width: 1024px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:2rem",
                    atRule: "@media only screen and (min-width: 832px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:3rem",
                    atRule: "@media only screen and (max-width: 831px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:4rem",
                    atRule: "@media only screen and (min-width: 1200px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "color:red",
                    atRule: "@media print",
                    selector: nil,
                    pseudo: nil
                )
            }

            var context = WHATWG.HTML.Context()
            registerAll(into: &context)
            let sheet = context.stylesheet

            var order: [String] = []
            var searchStart = sheet.startIndex
            while let mediaRange = sheet[searchStart...].firstRange(of: "@media") {
                guard let braceIndex = sheet[mediaRange.lowerBound...].firstIndex(of: "{") else {
                    break
                }
                order.append(String(sheet[mediaRange.lowerBound...braceIndex]))
                searchStart = sheet.index(after: braceIndex)
            }

            let expected = [
                "@media (prefers-color-scheme: dark){",
                "@media only screen and (min-width: 768px) and (max-width: 1024px){",
                "@media only screen and (min-width: 832px){",
                "@media only screen and (max-width: 831px){",
                "@media only screen and (min-width: 1200px){",
                "@media print{",
            ]
            #expect(
                order == expected,
                "media groups emitted in \(order) rather than registration order"
            )
        }

        @Test
        func `repeated stylesheet renders are byte-identical across 200 iterations`() {
            func renderOnce() -> String {
                var context = WHATWG.HTML.Context()
                _ = context.register(style: "color:#000", atRule: nil, selector: nil, pseudo: nil)
                _ = context.register(
                    style: "color:#fff",
                    atRule: "@media (prefers-color-scheme: dark)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:1rem",
                    atRule: "@media only screen and (min-width: 768px) and (max-width: 1024px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:2rem",
                    atRule: "@media only screen and (min-width: 832px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:3rem",
                    atRule: "@media only screen and (max-width: 831px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "font-size:4rem",
                    atRule: "@media only screen and (min-width: 1200px)",
                    selector: nil,
                    pseudo: nil
                )
                _ = context.register(
                    style: "color:red",
                    atRule: "@media print",
                    selector: nil,
                    pseudo: nil
                )
                return context.stylesheet
            }

            var distinct: Swift.Set<String> = []
            for _ in 0..<200 {
                distinct.insert(renderOnce())
            }
            #expect(
                distinct.count == 1,
                "in-process renders produced \(distinct.count) distinct outputs"
            )
        }
    }

    extension `Rendering Tests`.`Edge Case` {

        @Test
        func `empty content rendering`() throws {
            let empty = WHATWG.HTML.Empty()

            try WHATWG.HTML.Render.Configuration.$current.withValue(.default) {
                let rendered = try String(empty)

                #expect(rendered.isEmpty)
            }
        }
    }

    extension `Rendering Tests`.Integration {

        @Test
        func `nested elements rendering`() throws {
            let element = tag("div") {
                tag("p") {
                    WHATWG.HTML.Text("nested content")
                }
            }

            try WHATWG.HTML.Render.Configuration.$current.withValue(.default) {
                let bytes = ContiguousArray<Byte>(element)
                let rendered = try #require(String(validating: bytes, as: UTF8.self))

                #expect(rendered.contains("<div>"))
                #expect(rendered.contains("<p>"))
                #expect(rendered.contains("nested content"))
                #expect(rendered.contains("</p>"))
                #expect(rendered.contains("</div>"))
            }
        }

        @Test
        func `document rendering`() throws {
            let document = WHATWG.HTML.Document {
                tag("h1") {
                    WHATWG.HTML.Text("Hello World")
                }
            } head: {
                tag("title") {
                    WHATWG.HTML.Text("Test")
                }
            }

            try WHATWG.HTML.Render.Configuration.$current.withValue(.default) {
                let rendered = try String(document)

                #expect(rendered.contains("<!doctype html>"))
                #expect(rendered.contains("<title>Test</title>"))
                #expect(rendered.contains("<h1>Hello World</h1>"))
            }
        }
    }
#endif
