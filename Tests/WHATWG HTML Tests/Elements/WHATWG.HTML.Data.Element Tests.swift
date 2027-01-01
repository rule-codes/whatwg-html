import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Data.Element Tests` {

    @Test(.tags(.`section the-data-element`)) func `data has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Data.Element.tag == "data")
        #expect(WHATWG.HTML.Data.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Data.Element.content.model == .categories([.phrasing]))
    }
}
