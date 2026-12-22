#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Strike.Element Tests` {
        @Test func `the strike element encloses its content in its tag`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == "<strike>x</strike>")
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.Strike.Element()
            return try String(element { "x" })
        }
    }
#endif
