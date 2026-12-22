#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Head.Element Tests` {
        @Test func `the head element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.Head.Element()
            let html = try String(element { "x" })
            #expect(html == "<head>x</head>")
        }
    }
#endif
