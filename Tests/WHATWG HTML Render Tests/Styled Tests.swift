#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite
    struct `Styled Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `Styled Tests`.Unit {

        @Test
        func `inlineStyle creates styled element`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Styled content")
            }
            .inline(style: "color", "red")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("color:red"))
        }

        @Test
        func `multiple styles are applied`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            .inline(style: "color", "red")
            .inline(style: "margin", "10px")
            .inline(style: "padding", "5px")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("color:red"))
            #expect(rendered.contains("margin:10px"))
            #expect(rendered.contains("padding:5px"))
        }

        @Test
        func `content is preserved through styling`() throws {
            let html = tag("span") {
                WHATWG.HTML.Text("Original content")
            }
            .inline(style: "font-weight", "bold")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("Original content"))
            #expect(rendered.contains("<span"))
        }

        @Test
        func `nested content preserved`() throws {
            let html = tag("div") {
                tag("p") {
                    WHATWG.HTML.Text("Paragraph")
                }
            }
            .inline(style: "background", "white")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("<div"))
            #expect(rendered.contains("<p>"))
            #expect(rendered.contains("Paragraph"))
        }

        @Test
        func `chained styles all apply`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Multi-styled")
            }
            .inline(style: "color", "blue")
            .inline(style: "background-color", "yellow")
            .inline(style: "border", "1px solid black")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("color:blue"))
            #expect(rendered.contains("background-color:yellow"))
            #expect(rendered.contains("border:1px solid black"))
        }

        @Test
        func `style with media query`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Responsive")
            }
            .inline(
                style: "display",
                "none",
                atRule: .init(rawValue: "@media print"),
                selector: nil,
                pseudo: nil
            )

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("@media print"))
            #expect(rendered.contains("display:none"))
        }

        @Test
        func `multiple media queries`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            .inline(
                style: "width",
                "100%",
                atRule: .init(rawValue: "@media (max-width: 768px)"),
                selector: nil,
                pseudo: nil
            )
            .inline(
                style: "width",
                "50%",
                atRule: .init(rawValue: "@media (min-width: 769px)"),
                selector: nil,
                pseudo: nil
            )

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("@media (max-width: 768px)"))
            #expect(rendered.contains("@media (min-width: 769px)"))
        }

        @Test
        func `style with pseudo class`() throws {
            let html = tag("a") {
                WHATWG.HTML.Text("Hover me")
            }
            .attribute("href", "#")
            .inline(style: "color", "red", pseudo: .hover)

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains(":hover"))
            #expect(rendered.contains("color:red"))
        }

        @Test
        func `style preserved through type erasure`() throws {
            let original = tag("div") {
                WHATWG.HTML.Text("Erased")
            }
            .inline(style: "color", "green")

            let erased: WHATWG.HTML.Erased = .init(original)
            let rendered = try String(WHATWG.HTML.Document { erased })

            #expect(rendered.contains("color:green"))
            #expect(rendered.contains("Erased"))
        }
    }

    extension `Styled Tests`.`Edge Case` {

        @Test
        func `empty style value`() throws {
            let html = tag("div") {
                WHATWG.HTML.Text("Content")
            }
            .inline(style: "color", "")

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("<div"))
        }
    }

    extension `Styled Tests`.Integration {

        @Test
        func `conditional content with styles`() throws {
            let showFirst = true
            let html = WHATWG.HTML.Group {
                if showFirst {
                    tag("div") {
                        WHATWG.HTML.Text("First")
                    }
                    .inline(style: "color", "red")
                } else {
                    tag("div") {
                        WHATWG.HTML.Text("Second")
                    }
                    .inline(style: "color", "blue")
                }
            }

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("color:red"))
            #expect(!rendered.contains("color:blue"))
        }

        @Test
        func `array of styled elements`() throws {
            let colors = ["red", "green", "blue"]
            let html = WHATWG.HTML.Group {
                for color in colors {
                    tag("span") {
                        WHATWG.HTML.Text(color)
                    }
                    .inline(style: "color", color)
                }
            }

            let rendered = try String(WHATWG.HTML.Document { html })
            #expect(rendered.contains("color:red"))
            #expect(rendered.contains("color:green"))
            #expect(rendered.contains("color:blue"))
        }
    }
#endif
