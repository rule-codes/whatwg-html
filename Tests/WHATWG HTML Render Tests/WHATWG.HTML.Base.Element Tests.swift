#if Render
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Base.Element Tests` {
        @Test func `the base element writes its address`() throws {
            let element = WHATWG.HTML.Base.Element(href: .init(value: "/a"))
            let html = try String(element { "x" })
            #expect(html == #"<base href="/a">"#)
        }

        @Test func `the base element writes its target`() throws {
            let element = WHATWG.HTML.Base.Element(target: "_top")
            let html = try String(element { "x" })
            #expect(html == #"<base target="_top">"#)
        }

        @Test func `the base element writes its address and target together`() throws {
            let element = WHATWG.HTML.Base.Element(href: .init(value: "/a"), target: "_top")
            let html = try String(element { "x" })
            #expect(html == #"<base target="_top" href="/a">"#)
        }
    }
#endif
