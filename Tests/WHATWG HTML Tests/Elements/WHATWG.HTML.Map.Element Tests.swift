import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Map.Element Tests` {

    @Test(.tags(.`section the-map-element`)) func `map has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Map.Element.tag == "map")
        #expect(WHATWG.HTML.Map.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Map.Element.content.model == .transparent)
    }
}
