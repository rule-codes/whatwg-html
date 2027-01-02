import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Cite.Element Tests` {

    @Test(.tags(.`section the-cite-element`)) func `cite has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Cite.Element.tag == "cite")
        #expect(WHATWG.HTML.Cite.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Cite.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Cite.Element() == .init())
    }
}
