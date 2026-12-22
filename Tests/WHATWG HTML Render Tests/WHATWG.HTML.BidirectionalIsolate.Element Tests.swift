#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.BidirectionalIsolate.Element Tests` {
        @Test func `the bdi element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.BidirectionalIsolate.Element()
            let html = try String(element { "x" })
            #expect(html == "<bdi>x</bdi>")
        }
    }
#endif
