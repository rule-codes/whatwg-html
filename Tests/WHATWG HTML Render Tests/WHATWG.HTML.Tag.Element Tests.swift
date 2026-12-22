#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Tag.Element Tests` {
        @Test func `an element made for a type takes its name and shape from it`() {
            let element = WHATWG.HTML.Tag.Element(for: WHATWG.HTML.BR.Element.self) { WHATWG.HTML.Empty() }
            #expect(element.name == "br")
            #expect(element.isVoid)
            #expect(!element.isBlock)
        }

        @Test func `an element made for a name takes the shape of the known tag`() {
            let element = WHATWG.HTML.Tag.Element(tag: "wbr") { "x" }
            #expect(!element.isBlock)
            #expect(element.isVoid)
        }

        @Test func `an unknown name makes a block that takes content`() throws {
            let element = WHATWG.HTML.Tag.Element(tag: "my-card") { "x" }
            let html = try String(element)
            #expect(element.isBlock)
            #expect(html == "<my-card>x</my-card>")
        }

        @Test func `a custom element renders its content`() throws {
            let html = try String(tag("custom-element") { "custom" })
            #expect(html == "<custom-element>custom</custom-element>")
        }

        @Test func `a void element writes no closing tag`() throws {
            let html = try String(tag("img").attribute("src", "a.png").attribute("alt", "A"))
            #expect(html == #"<img src="a.png" alt="A">"#)
        }

        @Test func `fifty levels nest and close in order`() throws {
            let html = try String(nest(50))
            #expect(
                html
                    == "<i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i><i>deep</i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i></i>"
            )
        }

        @Test func `a view made of components renders each in place`() throws {
            let html = try String(Outer())
            #expect(html == "<div><span>Hello, a!</span><span>Hello, b!</span></div>")
        }
    }

    private func nest(_ depth: Int) -> WHATWG.HTML.Erased {
        guard depth > 0 else { return .init(WHATWG.HTML.Text("deep")) }
        return .init(tag("i") { nest(depth - 1) })
    }

    private struct Inner: WHATWG.HTML.View {
        let name: String
        var body: some WHATWG.HTML.View { tag("span") { "Hello, \(name)!" } }
    }

    private struct Outer: WHATWG.HTML.View {
        var body: some WHATWG.HTML.View {
            tag("div") {
                Inner(name: "a")
                Inner(name: "b")
            }
        }
    }
#endif
