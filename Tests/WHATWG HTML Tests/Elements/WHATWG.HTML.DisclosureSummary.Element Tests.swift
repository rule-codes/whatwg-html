import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.DisclosureSummary.Element Tests` {

    @Test(.tags(.`section the-summary-element`)) func `summary has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.DisclosureSummary.Element.tag == "summary")
        #expect(WHATWG.HTML.DisclosureSummary.Element.categories.isEmpty)
        #expect(WHATWG.HTML.DisclosureSummary.Element.content.model == .categories([.phrasing, .heading]))
        #expect(WHATWG.HTML.DisclosureSummary.Element() == .init())
    }
}
