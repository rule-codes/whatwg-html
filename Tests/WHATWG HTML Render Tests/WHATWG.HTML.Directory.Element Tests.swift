#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Directory.Element Tests` {
        @Test func `the dir element writes each value it holds as an attribute`() throws {
            let subject: any Rendering = Subject()
            let html = try subject.rendered()
            #expect(html == "<dir compact>x</dir>")
        }
    }

    private protocol Rendering {
        func rendered() throws -> String
    }

    private struct Subject: Rendering {
        @available(*, deprecated)
        func rendered() throws -> String {
            let element = WHATWG.HTML.Directory.Element(
                compact: .init()
            )
            return try String(element { "x" })
        }
    }
#endif
