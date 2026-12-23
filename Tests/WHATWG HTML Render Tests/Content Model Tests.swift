#if Render
    import IETF_RFC_2045
    import IETF_RFC_5646
    import IETF_RFC_6531
    import ISO_8601_1
    import WHATWG_HTML
    import WHATWG_HTML_Render
    import Testing

    @Suite struct `Content Model Tests` {
        @available(*, deprecated)
        @Test func `the content model answers what an element may hold`() throws {
            #expect(WHATWG.HTML.Content.isTransparent("a"))
            #expect(!WHATWG.HTML.Content.isTransparent("p"))
            #expect(!(.nothing as WHATWG.HTML.Content.Model).allows(category: .flow))
            #expect(!(.nothing as WHATWG.HTML.Content.Model).allowsText)
            #expect(!(.text as WHATWG.HTML.Content.Model).allows(category: .flow))
            #expect((.text as WHATWG.HTML.Content.Model).allowsText)
            #expect((.flow as WHATWG.HTML.Content.Model).allows(category: .flow))
            #expect((.flow as WHATWG.HTML.Content.Model).allowsText)
            #expect((.transparent as WHATWG.HTML.Content.Model).allows(category: .flow))
            #expect((.transparent as WHATWG.HTML.Content.Model).allowsText)
            #expect(!([.metadata] as WHATWG.HTML.Content.Model).allows(category: .flow))
            #expect(!([.metadata] as WHATWG.HTML.Content.Model).allowsText)
        }
    }
#endif
