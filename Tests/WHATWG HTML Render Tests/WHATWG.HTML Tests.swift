#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML Tests` {
        @Test func `each entity is its escape`() {
            let entities: [[Byte]] = [.html.doubleQuotationMark, .html.apostrophe, .html.ampersand, .html.lt, .html.gt]
            let text = entities.map { String(decoding: $0.map(\.bitPattern), as: UTF8.self) }
            #expect(text == ["&quot;", "&#39;", "&amp;", "&lt;", "&gt;"])
        }
    }
#endif
