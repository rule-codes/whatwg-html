#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.TableHead.Element Tests` {
        @Test func `the thead element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.TableHead.Element()
            let html = try String(element { "x" })
            #expect(html == "<thead>x</thead>")
        }
    }
#endif
