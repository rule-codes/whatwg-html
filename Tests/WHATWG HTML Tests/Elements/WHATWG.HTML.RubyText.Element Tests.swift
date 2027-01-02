import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.RubyText.Element Tests` {

    @Test(.tags(.`section the-rt-element`)) func `rt has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.RubyText.Element.tag == "rt")
        #expect(WHATWG.HTML.RubyText.Element.categories.isEmpty)
        #expect(WHATWG.HTML.RubyText.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.RubyText.Element() == .init())
    }
}
