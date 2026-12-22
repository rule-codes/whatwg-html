#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `StringProtocol Tests` {
        @Test func `text renders as itself`() throws {
            let html = try String(WHATWG.HTML.Text("simple text"))
            #expect(html == "simple text")
        }

        @Test func `an empty view renders as no text`() throws {
            let html = try String(WHATWG.HTML.Empty())
            #expect(html.isEmpty)
        }

        @Test func `a view renders with its attributes`() throws {
            let html = try String(tag("div") { "content" }.attribute("class", "c").attribute("id", "i"))
            #expect(html == #"<div class="c" id="i">content</div>"#)
        }

        @Test func `a nested view renders inside its parents`() throws {
            let html = try String(
                tag("article") {
                    tag("header") { tag("h1") { "Title" } }
                    tag("section") { tag("p") { "Text" } }
                }
            )
            #expect(html == "<article><header><h1>Title</h1></header><section><p>Text</p></section></article>")
        }

        @Test func `a document renders with its head and body`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "content" } })
            #expect(html == "<!doctype html><html><head></head><body><div>content</div></body></html>")
        }

        @Test func `a loop is rendered in full`() throws {
            let html = try String(
                tag("ul") {
                    for i in 1...3 { tag("li") { "Item \(i)" } }
                }
            )
            #expect(html == "<ul><li>Item 1</li><li>Item 2</li><li>Item 3</li></ul>")
        }

        @Test func `the asynchronous forms write what the synchronous ones write`() async throws {
            let view = WHATWG.HTML.Document { tag("main") { "Body" }.inline(style: "color", "blue") }
            let now = try { () throws(WHATWG.HTML.Render.Configuration.Error) in try String(view, configuration: .pretty) }()
            let later = await String(view, configuration: .pretty)
            #expect(now == later)
        }

        @Test func `the asynchronous form of a view writes its markup`() async {
            let html = await String(tag("a") { "Link" }.attribute("href", "https://example.com").inline(style: "color", "red"))
            #expect(html == #"<a class="color-0" href="https://example.com">Link</a>"#)
        }

        @Test func `the asynchronous form of an empty view writes nothing`() async {
            let html = await String(WHATWG.HTML.Empty())
            #expect(html.isEmpty)
        }

        @Test func `renders that run together stay apart`() async throws {
            let results = try await withThrowingTaskGroup(of: (Int, String).self) { group in
                for i in 0..<4 {
                    group.addTask {
                        (i, try String(WHATWG.HTML.Document { tag("p") { "Item \(i)" }.inline(style: "order", "\(i)") }))
                    }
                }
                return try await group.reduce(into: [Int: String]()) { $0[$1.0] = $1.1 }
            }
            let expected = Swift.Dictionary(
                uniqueKeysWithValues: (0..<4).map { i in
                    (i, "<!doctype html><html><head><style>.order-0{order:\(i)}</style></head><body><p class=\"order-0\">Item \(i)</p></body></html>")
                }
            )
            #expect(results == expected)
        }
    }
#endif
