import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Legend.Element Tests` {

    @Test(.tags(.`section the-legend-element`)) func `legend has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Legend.Element.tag == "legend")
        #expect(WHATWG.HTML.Legend.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Legend.Element.content.model == .categories([.phrasing, .heading]))
        #expect(WHATWG.HTML.Legend.Element() == .init())
    }
}
