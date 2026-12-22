#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite
    struct `Async Tests` {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }

    extension `Async Tests`.Unit {
        @Test(.timeLimit(.minutes(1)))
        func `async and sync rendering produce same output`() async throws {
            struct TestHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        tag("h1") { WHATWG.HTML.Text("Header1") }
                        tag("p") { WHATWG.HTML.Text("Content") }
                    }
                }
            }

            let html = WHATWG.HTML.Document {
                TestHTML()
            } head: {
                tag("title") { WHATWG.HTML.Text("Title") }
            }
            let syncResult = {
                String(decoding: [Byte](html, configuration: .pretty), as: UTF8.self)
            }()
            let asyncResult = await String(html, configuration: .pretty)

            #expect(syncResult == asyncResult)
            print(syncResult)
        }

        @Test(.timeLimit(.minutes(1)))
        func `async bytes matches sync bytes`() async {
            let html = tag("p") { WHATWG.HTML.Text("Test content") }
            let syncBytes = { [Byte](html) }()
            let asyncBytes = await [Byte](html)

            #expect(syncBytes == asyncBytes)
        }

        @Test
        func `sync rendering produces complete content`() {
            struct TestHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    tag("ul") {
                        for i in 1...5 {
                            tag("li") { WHATWG.HTML.Text("Item \(i)") }
                        }
                    }
                }
            }

            let html = TestHTML()
            let bytes = [Byte](html)
            let result = String(decoding: bytes, as: UTF8.self)

            for i in 1...5 {
                #expect(result.contains("Item \(i)"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `async rendering preserves styles`() async {
            struct StyledHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    tag("div") {
                        WHATWG.HTML.Text("Styled")
                    }
                    .inline(style: "color", "red")
                    .inline(style: "font-size", "16px")
                }
            }

            let html = StyledHTML()
            let result = await String(html)

            #expect(result.contains("color"))
            #expect(result.contains("font-size"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `async rendering preserves attributes`() async {
            struct AttributedHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    tag("a") {
                        WHATWG.HTML.Text("Link")
                    }
                    .attribute("href", "https://example.com")
                    .attribute("class", "link")
                }
            }

            let html = AttributedHTML()
            let result = await String(html)

            #expect(result.contains("href=\"https://example.com\""))
            #expect(result.contains("class=\"link\""))
        }

        @Test(.timeLimit(.minutes(1)))
        func `multiple sequential async operations`() async throws {
            struct TestHTML: WHATWG.HTML.View, Sendable {
                let id: Int
                var body: some WHATWG.HTML.View {
                    tag("div") { WHATWG.HTML.Text("ID: \(id)") }
                }
            }

            for html in (1...5).map(TestHTML.init(id:)) {
                let result = await String(html)
                #expect(result.contains("ID: \(html.id)"))
            }
        }
    }

    extension `Async Tests`.`Edge Case` {
        @Test(.timeLimit(.minutes(1)))
        func `async with empty content`() async {
            struct EmptyHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    WHATWG.HTML.Empty()
                }
            }

            let html = EmptyHTML()
            let result = await [Byte](html)

            #expect(result.isEmpty)
        }
    }

    extension `Async Tests`.Integration {
        @Test(.timeLimit(.minutes(1)))
        func `concurrent renders are isolated`() async throws {
            let results = try await withThrowingTaskGroup(of: String.self) { group in
                for i in 0..<10 {
                    group.addTask {
                        let html = WHATWG.HTML.Document {
                            tag("div") {
                                WHATWG.HTML.Text("Item \(i)")
                            }
                            .inline(style: "order", "\(i)")
                        }
                        return try String(html)
                    }
                }

                var collected: [String] = []
                for try await result in group {
                    collected.append(result)
                }
                return collected
            }

            #expect(results.count == 10)
            for result in results {
                #expect(result.contains("<div"))
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `TaskLocal configuration isolation`() async {
            let results = await withTaskGroup(of: Bool.self) { group in
                group.addTask {
                    WHATWG.HTML.Render.Configuration.$current.withValue(.email) {
                        WHATWG.HTML.Render.Configuration.current.forceImportant
                    }
                }
                group.addTask {
                    WHATWG.HTML.Render.Configuration.$current.withValue(.default) {
                        WHATWG.HTML.Render.Configuration.current.forceImportant
                    }
                }

                var bools: [Bool] = []
                for await result in group {
                    bools.append(result)
                }
                return bools
            }

            #expect(results.contains(true))
            #expect(results.contains(false))
        }

        @Test
        func `document sync rendering includes all parts`() {
            struct StyledMainHTML: WHATWG.HTML.View, Sendable {
                var body: some WHATWG.HTML.View {
                    tag("main") {
                        WHATWG.HTML.Text("Body content")
                    }
                    .inline(style: "color", "blue")
                }
            }

            let document = WHATWG.HTML.Document {
                StyledMainHTML()
            }

            let bytes = [Byte](document)
            let result = String(decoding: bytes, as: UTF8.self)

            #expect(result.contains("<!doctype html>"))
            #expect(result.contains("<style>"))
            #expect(result.contains("color:blue"))
            #expect(result.contains("Body content"))
        }

        @Test(.timeLimit(.minutes(1)))
        func `parallel async rendering`() async {
            let htmls = (1...10).map { i in
                tag("p") { WHATWG.HTML.Text("Parallel \(i)") }
            }

            await withTaskGroup(of: (Int, String).self) { group in
                for (index, html) in htmls.enumerated() {
                    group.addTask {
                        let result = await String(html)
                        return (index, result)
                    }
                }

                for await (index, result) in group {
                    #expect(result.contains("Parallel \(index + 1)"))
                }
            }
        }
    }
#endif
