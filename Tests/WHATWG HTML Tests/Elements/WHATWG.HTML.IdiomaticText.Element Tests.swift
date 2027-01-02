import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.IdiomaticText.Element Tests` {

    @Test(.tags(.`section the-i-element`)) func `i has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.IdiomaticText.Element.tag == "i")
        #expect(WHATWG.HTML.IdiomaticText.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.IdiomaticText.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.IdiomaticText.Element() == .init())
    }
}
