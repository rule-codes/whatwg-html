import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ContentDivision.Element Tests` {

    @Test(.tags(.`section the-div-element`)) func `div has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ContentDivision.Element.tag == "div")
        #expect(WHATWG.HTML.ContentDivision.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.ContentDivision.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.ContentDivision.Element() == .init())
    }
}
