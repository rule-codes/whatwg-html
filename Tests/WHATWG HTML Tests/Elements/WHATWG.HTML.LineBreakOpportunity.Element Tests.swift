import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.LineBreakOpportunity.Element Tests` {

    @Test(.tags(.`section the-wbr-element`)) func `wbr has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.LineBreakOpportunity.Element.tag == "wbr")
        #expect(WHATWG.HTML.LineBreakOpportunity.Element.categories == [.flow, .phrasing])
        #expect(WHATWG.HTML.LineBreakOpportunity.Element.content.model == .nothing)
        #expect(WHATWG.HTML.LineBreakOpportunity.Element() == .init())
    }
}
