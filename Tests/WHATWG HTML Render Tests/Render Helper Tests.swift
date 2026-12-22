#if Render
    import Byte
    import Renderer
    import Renderer_Document
    import W3C_CSS
    import WHATWG_HTML
    import WHATWG_HTML_Render
    import Testing

    @Suite struct `Render Helper Tests` {
        typealias Context = WHATWG.HTML.Style.Rule.Context
        private let media = WHATWG.HTML.Style.Rule.At(rawValue: "@media print")

        private var div: WHATWG.HTML.ContentDivision.Element { .init() }

        @Test func `a style context is made from one of its parts`() {
            let query: WHATWG.HTML.Style.Rule.At.Media? = media
            let pseudo: WHATWG.HTML.Pseudo? = .hover
            let selector: WHATWG.HTML.Selector? = "a"
            #expect(Context(media: query) == Context(atRule: query))
            #expect(Context(pseudo: pseudo) == Context(atRule: nil, pseudo: pseudo))
            #expect(Context(selector: selector) == Context(atRule: nil, selector: selector))
        }

        @Test func `merging style contexts joins their at rules and pseudos`() {
            let outer = Context(atRule: media, pseudo: .hover)
            let merged = outer.merging(with: Context(atRule: media, pseudo: .after))
            #expect(merged.pseudo == WHATWG.HTML.Pseudo.hover + .after)
            #expect(merged.enclosing == outer.enclosing?.joined(with: media))
        }

        @Test func `merging a context without an at rule keeps the other's`() {
            let other = Context(atRule: media)
            #expect(Context.default.merging(with: other).enclosing == media)
        }

        @Test func `style rules are equal when every part is`() {
            let rule = WHATWG.HTML.Style.Rule(declaration: "color:red", pseudo: .hover)
            #expect(rule == WHATWG.HTML.Style.Rule(declaration: "color:red", pseudo: .hover))
            #expect(rule != WHATWG.HTML.Style.Rule(declaration: "color:red"))
        }

        @Test func `functional pseudo classes take their argument`() {
            #expect(WHATWG.HTML.Pseudo.nthLastOfType(2).rawValue == ":nth-last-of-type(2)")
            #expect(WHATWG.HTML.Pseudo.is("a").rawValue == ":is(a)")
        }

        @Test func `an inline style takes the current style context`() throws {
            let styled = Context.$current.withValue(Context(pseudo: .hover)) {
                div { "x" }.inline(style: Declared?.some(Declared("color", "red")))
            }
            #expect(try String(styled).hasPrefix("<div class="))
        }

        @Test func `an option without content writes its attributes`() throws {
            let option = WHATWG.HTML.Option.Element(value: "v")
            #expect(try String(option) == #"<option value="v"></option>"#)
        }

        @Test func `elements take no content by default`() throws {
            #expect(try String(WHATWG.HTML.Textarea.Element().callAsFunction()) == "<textarea></textarea>")
            #expect(try String(WHATWG.HTML.Tag.Element<Never>(tag: "x")) == "<x></x>")
        }

        @Test func `an empty builder writes nothing`() throws {
            #expect(try String(div {}) == "<div></div>")
        }

        @Test func `attributes are added to elements that have some`() throws {
            let html = div { "x" }.attribute("a", "1").attribute("b", "2").data(WHATWG.HTML.Data.Attribute?.none)
            #expect(try String(html) == #"<div a="1" b="2">x</div>"#)
        }

        @Test func `bytes name the html namespace`() {
            #expect(ContiguousArray<Byte>.html == WHATWG.HTML.self)
        }

        @Test func `a document is written asynchronously as bytes and text`() async {
            let document = WHATWG.HTML.Document { "x" }
            let text = await document.string()
            let bytes = await document.bytes()
            #expect(text.contains("<body>"))
            #expect(String(decoding: bytes, as: UTF8.self) == text)
        }
    }
#endif
