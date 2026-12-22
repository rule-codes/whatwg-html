#if Render
    import Byte
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `RangeReplaceableCollection Tests` {

        @Test func `Array Byte renders HTML view`() {
            let bytes: [Byte] = .init(tag("div") { "hello" })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<div>hello</div>")
        }

        @Test func `ContiguousArray Byte renders HTML view`() {
            let bytes: ContiguousArray<Byte> = .init(tag("span") { "content" })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<span>content</span>")
        }

        @Test func `renders with the configuration it is given`() {
            let bytes: [Byte] = .init(tag("div") { "test" }, configuration: .pretty)
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(
                text == """
                    <div>test
                    </div>
                    """
            )
        }

        @Test func `fragment carries its stylesheet before the view`() {
            let view = tag("div") { "styled" }.inline(style: "color", "red")
            let bytes = [Byte](fragment: view, scope: "results")
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == #"<style>.results-color-0{color:red}</style><div class="results-color-0">styled</div>"#)
        }

        @Test func `fragment without styles is the view alone`() {
            let view = tag("p") { "plain" }
            #expect([Byte](fragment: view, scope: "results") == [Byte](view))
        }

        @Test func `async Array Byte renders HTML view`() async {
            let bytes: [Byte] = await .init(tag("article") { "async content" })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<article>async content</article>")
        }

        @Test func `async ContiguousArray Byte renders HTML view`() async {
            let bytes: ContiguousArray<Byte> = await .init(tag("section") { "async section" })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<section>async section</section>")
        }

        @Test func `Array Byte renders empty HTML`() {
            let bytes: [Byte] = .init(WHATWG.HTML.Empty())
            #expect(bytes.isEmpty)
        }

        @Test func `Array Byte renders HTML document`() {
            let bytes: [Byte] = .init(WHATWG.HTML.Document { tag("h1") { "Title" } })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<!doctype html><html><head></head><body><h1>Title</h1></body></html>")
        }

        @Test func `async Array Byte renders HTML document`() async {
            let bytes: [Byte] = await .init(WHATWG.HTML.Document { tag("p") { "Async document" } })
            let text = String(decoding: bytes.map(\.bitPattern), as: UTF8.self)
            #expect(text == "<!doctype html><html><head></head><body><p>Async document</p></body></html>")
        }

        @Test
        func `raw rendering preserves every byte pattern`() {
            let input = (UInt8.min...UInt8.max).map(Byte.init(bitPattern:))
            let output = [Byte](WHATWG.HTML.Raw(input))
            #expect(output == input)
        }

        @Test func `the byte forms write the same markup`() async {
            let view = tag("section") { "Configured" }
            let now = { [Byte](view, configuration: .pretty) }()
            let later = await [Byte](view, configuration: .pretty)
            #expect(now == later)
            let nothing = await [Byte](WHATWG.HTML.Empty())
            #expect(nothing.isEmpty)
        }
    }
#endif
