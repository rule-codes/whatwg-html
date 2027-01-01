import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.InlineQuotation.Element Tests` {

    @Test(.tags(.`section the-q-element`)) func `q has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.InlineQuotation.Element.tag == "q")
        #expect(WHATWG.HTML.InlineQuotation.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.InlineQuotation.Element.content.model == .categories([.phrasing]))
    }
}
