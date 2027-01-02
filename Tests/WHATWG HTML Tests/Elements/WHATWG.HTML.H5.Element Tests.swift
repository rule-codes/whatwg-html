import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.H5.Element Tests` {

    @Test(.tags(.`section the-h1,-h2,-h3,-h4,-h5,-and-h6-elements`)) func `h5 has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.H5.Element.tag == "h5")
        #expect(WHATWG.HTML.H5.Element.categories == [.flow, .heading, .palpable])
        #expect(WHATWG.HTML.H5.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.H5.Element() == .init())
    }
}
