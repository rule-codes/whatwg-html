#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.RubyTextContainer.Element Tests` {
        @Test func `the rtc element encloses its content in its tag`() throws {
            let element = WHATWG.HTML.RubyTextContainer.Element()
            let html = try String(element { "x" })
            #expect(html == "<rtc>x</rtc>")
        }
    }
#endif
