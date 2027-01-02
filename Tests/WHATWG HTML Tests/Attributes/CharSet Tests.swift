import Testing
import WHATWG_HTML

@Suite struct `CharSet Tests` {

    @Test(.tags(.`section the-meta-element`)) func `a meta element declares its encoding as utf-8`() {
        let charset: WHATWG.HTML.CharSet.Attribute = .utf8
        #expect(WHATWG.HTML.CharSet.Attribute.attribute == "charset")
        #expect(charset.serialized == "utf-8")
    }
}
