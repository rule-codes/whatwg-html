#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `Renderer.Document.Conditional+HTML.View Tests` {
        @Test func `an if with else renders the true branch`() throws {
            let flag = true
            let html = try String(
                tag("div") {
                    if flag {
                        tag("a") { "yes" }.attribute("href", "/")
                    } else {
                        "no"
                    }
                }
            )
            #expect(html == #"<div><a href="/">yes</a></div>"#)
        }

        @Test func `an if with else renders the false branch`() throws {
            let flag = false
            let html = try String(
                tag("div") {
                    if flag {
                        tag("a") { "yes" }.attribute("href", "/")
                    } else {
                        "no"
                    }
                }
            )
            #expect(html == "<div>no</div>")
        }

        @Test func `an if without else renders nothing when false is false`() throws {
            let flag = false
            let html = try String(
                tag("div") {
                    if flag { "shown" }
                }
            )
            #expect(html == "<div></div>")
        }

        @Test func `nested conditions reach the inner branch`() throws {
            let outer = true
            let inner = false
            let html = try String(
                tag("div") {
                    if outer {
                        if inner { "in" } else { "out" }
                    }
                }
            )
            #expect(html == "<div>out</div>")
        }
    }
#endif
