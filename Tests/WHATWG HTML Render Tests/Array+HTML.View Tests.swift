#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Array+HTML.View Tests` {
        @Test func `a loop renders each element in order`() throws {
            let html = try String(
                tag("ul") {
                    for (index, name) in ["A", "B"].enumerated() {
                        tag("li") { "\(index): \(name)" }.attribute("id", name)
                    }
                }
            )
            #expect(html == #"<ul><li id="A">0: A</li><li id="B">1: B</li></ul>"#)
        }

        @Test func `a loop over nothing renders nothing`() throws {
            let html = try String(
                WHATWG.HTML.Group {
                    for name in [String]() { tag("li") { name } }
                }
            )
            #expect(html.isEmpty)
        }

        @Test func `a mapped array is a view`() throws {
            let html = try String(
                tag("select") {
                    ["a", "b"].map { name in tag("option") { name } }
                }
            )
            #expect(html == "<select><option>a</option><option>b</option></select>")
        }

        @Test func `many siblings are all written in order`() throws {
            let html = try String(
                WHATWG.HTML.Group {
                    for i in 0..<1000 { tag("i") { "\(i)" } }
                }
            )
            let expected = (0..<1000).map { "<i>\($0)</i>" }.joined()
            #expect(html == expected)
        }
    }
#endif
