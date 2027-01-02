import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.RubyParenthesis.Element Tests` {

    @Test(.tags(.`section the-rp-element`)) func `rp has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.RubyParenthesis.Element.tag == "rp")
        #expect(WHATWG.HTML.RubyParenthesis.Element.categories.isEmpty)
        #expect(WHATWG.HTML.RubyParenthesis.Element.content.model == .text)
        #expect(WHATWG.HTML.RubyParenthesis.Element() == .init())
    }
}
