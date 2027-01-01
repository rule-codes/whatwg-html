import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Label.Element Tests` {

    @Test(.tags(.`section the-label-element`)) func `label has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Label.Element.tag == "label")
        #expect(WHATWG.HTML.Label.Element.categories == [.flow, .phrasing, .interactive, .palpable])
        #expect(WHATWG.HTML.Label.Element.content.model == .categories([.phrasing]))
    }
}
