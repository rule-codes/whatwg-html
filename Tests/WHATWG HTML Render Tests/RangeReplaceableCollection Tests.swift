#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite
    struct `RangeReplaceableCollection Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `RangeReplaceableCollection Tests`.Unit {

        @Test
        func `Array Byte renders HTML view`() {
            let html = tag("div") { WHATWG.HTML.Text("hello") }
            let bytes: [Byte] = .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<div>"))
            #expect(string.contains("hello"))
            #expect(string.contains("</div>"))
        }

        @Test
        func `ContiguousArray Byte renders HTML view`() {
            let html = tag("span") { WHATWG.HTML.Text("content") }
            let bytes: ContiguousArray<Byte> = .init(html)
            let string = String(decoding: Array(bytes), as: UTF8.self)
            #expect(string.contains("<span>"))
            #expect(string.contains("content"))
            #expect(string.contains("</span>"))
        }

        @Test
        func `renders with custom configuration`() {
            let html = tag("div") { WHATWG.HTML.Text("test") }
            let config = WHATWG.HTML.Render.Configuration(
                forceImportant: false,
                indentation: [],
                newline: [],
                reservedCapacity: 1024
            )
            let bytes: [Byte] = .init(html, configuration: config)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<div>"))
        }

        @Test
        func `fragment carries its stylesheet before the view`() {
            let html = tag("div") { WHATWG.HTML.Text("styled") }
                .inline(style: "color", "red")
            let string = String(decoding: [Byte](fragment: html, scope: "results"), as: UTF8.self)
            #expect(string.hasPrefix("<style>"))
            #expect(string.contains(".results-color-0{color:red}"))
            #expect(string.contains("class=\"results-color-0\""))
        }

        @Test
        func `fragment without styles is the view alone`() {
            let html = tag("p") { WHATWG.HTML.Text("plain") }
            #expect([Byte](fragment: html, scope: "results") == [Byte](html))
        }

        @Test(.timeLimit(.minutes(1)))
        func `async Array Byte renders HTML view`() async {
            let html = tag("article") { WHATWG.HTML.Text("async content") }
            let bytes: [Byte] = await .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<article>"))
            #expect(string.contains("async content"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `async ContiguousArray Byte renders HTML view`() async {
            let html = tag("section") { WHATWG.HTML.Text("async section") }
            let bytes: ContiguousArray<Byte> = await .init(html)
            let string = String(decoding: Array(bytes), as: UTF8.self)
            #expect(string.contains("<section>"))
        }

        @Test
        func `renders Group`() {
            let html = WHATWG.HTML.Group {
                tag("span") { WHATWG.HTML.Text("a") }
                tag("span") { WHATWG.HTML.Text("b") }
            }
            let bytes: [Byte] = .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<span>a</span>"))
            #expect(string.contains("<span>b</span>"))
        }

        @Test
        func `renders array of views`() {
            let items = ["one", "two", "three"]
            let html = items.map { item in
                tag("li") { WHATWG.HTML.Text(item) }
            }
            let bytes: [Byte] = .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<li>one</li>"))
            #expect(string.contains("<li>two</li>"))
            #expect(string.contains("<li>three</li>"))
        }

        @Test
        func `renders HTML.Raw`() {
            let html = WHATWG.HTML.Raw("<custom-element>raw</custom-element>")
            let bytes: [Byte] = .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string == "<custom-element>raw</custom-element>")
        }
    }

    extension `RangeReplaceableCollection Tests`.`Edge Case` {

        @Test
        func `Array Byte renders empty HTML`() {
            let html = WHATWG.HTML.Empty()
            let bytes: [Byte] = .init(html)
            #expect(bytes.isEmpty)
        }

        @Test
        func `Array Byte renders nested HTML`() {
            let html = tag("div") {
                tag("p") {
                    WHATWG.HTML.Text("nested")
                }
            }
            let bytes: [Byte] = .init(html)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<div>"))
            #expect(string.contains("<p>"))
            #expect(string.contains("nested"))
        }
    }

    extension `RangeReplaceableCollection Tests`.Integration {

        @Test
        func `Array Byte renders HTML document`() {
            let document = WHATWG.HTML.Document {
                tag("h1") { WHATWG.HTML.Text("Title") }
            }
            let bytes: [Byte] = .init(document)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<!doctype html>"))
            #expect(string.contains("<html>"))
            #expect(string.contains("<h1>"))
            #expect(string.contains("Title"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `async Array Byte renders HTML document`() async {
            let document = WHATWG.HTML.Document {
                tag("p") { WHATWG.HTML.Text("Async document") }
            }
            let bytes: [Byte] = await .init(document)
            let string = String(decoding: bytes, as: UTF8.self)
            #expect(string.contains("<!doctype html>"))
            #expect(string.contains("Async document"))
        }
    }

    extension `RangeReplaceableCollection Tests`.Integration {
        @Test
        func `raw rendering preserves every byte pattern`() {
            let input = (UInt8.min...UInt8.max).map(Byte.init(bitPattern:))
            let output = [Byte](WHATWG.HTML.Raw(input))
            #expect(output == input)
        }
    }
#endif
