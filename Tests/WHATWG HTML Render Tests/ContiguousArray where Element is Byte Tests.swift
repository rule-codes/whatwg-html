#if Render
    import Byte
    import WHATWG_HTML_Render
    import Testing
    import WHATWG_HTML

    @Suite struct `ContiguousArray where Element is Byte Tests` {
        @Test func `the byte array names the HTML namespace`() {
            #expect(ContiguousArray<Byte>.html == WHATWG.HTML.self)
        }
    }
#endif
