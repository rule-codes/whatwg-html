import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.H3.Element Tests` {

    @Test(.tags(.`section the-h1,-h2,-h3,-h4,-h5,-and-h6-elements`)) func `h3 has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.H3.Element.tag == "h3")
        #expect(WHATWG.HTML.H3.Element.categories == [.flow, .heading, .palpable])
        #expect(WHATWG.HTML.H3.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.H3.Element() == .init())
    }
}
