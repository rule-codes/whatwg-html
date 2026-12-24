import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Escaping Tests` {

    @Test func `text keeps its quotes and an attribute value does not`() {
        #expect(WHATWG.HTML.Escaping.text.escape("a&b<c>\"\u{A0}é") == "a&amp;b&lt;c&gt;\"&nbsp;é")
        #expect(WHATWG.HTML.Escaping.attribute.escape("a&b<c>\"\u{A0}é") == "a&amp;b&lt;c&gt;&quot;&nbsp;é")
    }

    @Test func `the byte of a no-break space in another character stays`() {
        #expect(WHATWG.HTML.Escaping.text.escape("à\u{E0}\u{4820}") == "à\u{E0}\u{4820}")
    }

    @Test func `escaped bytes are added to what is there`() {
        var bytes = Array("x".utf8)
        WHATWG.HTML.Escaping.text.escape("<", into: &bytes)
        #expect(bytes == Array("x&lt;".utf8))
    }
}
