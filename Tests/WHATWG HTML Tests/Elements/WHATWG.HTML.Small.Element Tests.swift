import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Small.Element Tests` {

    @Test(.tags(.`section the-small-element`)) func `small has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Small.Element.tag == "small")
        #expect(WHATWG.HTML.Small.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Small.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Small.Element() == .init())
    }
}
