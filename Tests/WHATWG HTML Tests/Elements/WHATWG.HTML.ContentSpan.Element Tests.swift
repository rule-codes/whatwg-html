import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ContentSpan.Element Tests` {

    @Test(.tags(.`section the-span-element`)) func `span has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ContentSpan.Element.tag == "span")
        #expect(WHATWG.HTML.ContentSpan.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.ContentSpan.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.ContentSpan.Element() == .init())
    }
}
