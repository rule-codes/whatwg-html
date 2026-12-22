#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `Array where Element is Byte Tests` {
        @Test func `the byte array names the HTML namespace`() {
            #expect([Byte].html == WHATWG.HTML.self)
        }
    }
#endif
