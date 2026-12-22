#if Render
    import Byte
    import Testing

    @testable import WHATWG_HTML_Render

    @Suite
    struct `Never Tests` {
        @Suite struct Unit {}
        @Suite struct Integration {}
    }

    extension `Never Tests`.Unit {

        @Test
        func `conforms to HTML.View`() {
            func acceptsHTML<T: WHATWG.HTML.View>(_ type: T.Type) -> Bool {
                return true
            }

            #expect(acceptsHTML(Never.self))
        }

        @Test
        func `Never body allows custom rendering`() throws {
            struct CustomHTML: WHATWG.HTML.View {
                typealias Body = Never
                var body: Never { fatalError("body should not be called") }

                static func _render(
                    _ view: borrowing Self,
                    context: inout Renderer.Document.Context
                ) {
                    context.write(raw: [Byte](utf8: "Custom"))
                }
            }

            let rendered = try String(CustomHTML())
            #expect(rendered == "Custom")
        }

        @Test
        func `enables compile-time safety`() {
            func usesHTML<T: WHATWG.HTML.View>(_ html: T) -> String {
                return String(describing: type(of: html))
            }

            let text = WHATWG.HTML.Text("test")
            let empty = WHATWG.HTML.Empty()
            let raw = WHATWG.HTML.Raw("raw")

            #expect(usesHTML(text) == "Text")
            #expect(usesHTML(empty) == "Empty")
            #expect(usesHTML(raw) == "Raw")
        }
    }

    extension `Never Tests`.Integration {

        @Test
        func `HTML.Text body is Never`() throws {
            let text = WHATWG.HTML.Text("Direct render")
            let rendered = try String(text)
            #expect(rendered == "Direct render")
        }

        @Test
        func `HTML.Empty body is Never`() throws {
            let empty = WHATWG.HTML.Empty()
            let rendered = try String(empty)
            #expect(rendered.isEmpty)
        }

        @Test
        func `HTML.Raw body is Never`() throws {
            let raw = WHATWG.HTML.Raw("<b>Bold</b>")
            let rendered = try String(raw)
            #expect(rendered == "<b>Bold</b>")
        }
    }
#endif
