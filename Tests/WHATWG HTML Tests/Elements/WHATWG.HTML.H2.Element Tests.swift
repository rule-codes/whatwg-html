import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.H2.Element Tests` {

    @Test(.tags(.`section the-h1,-h2,-h3,-h4,-h5,-and-h6-elements`)) func `h2 has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.H2.Element.tag == "h2")
        #expect(WHATWG.HTML.H2.Element.categories == [.flow, .heading, .palpable])
        #expect(WHATWG.HTML.H2.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.H2.Element() == .init())
    }
}
