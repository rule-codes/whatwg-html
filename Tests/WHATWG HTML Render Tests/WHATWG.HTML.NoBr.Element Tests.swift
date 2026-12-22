#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.NoBr.Element Tests` {
        @Test func `the nobr element encloses its content in its tag`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == "<nobr>x</nobr>")
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.NoBr.Element()
            return try String(element { "x" })
        }
    }
#endif
