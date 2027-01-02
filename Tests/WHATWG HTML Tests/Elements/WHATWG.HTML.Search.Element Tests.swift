import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Search.Element Tests` {

    @Test(.tags(.`section the-search-element`)) func `search has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Search.Element.tag == "search")
        #expect(WHATWG.HTML.Search.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Search.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.Search.Element() == .init())
    }
}
