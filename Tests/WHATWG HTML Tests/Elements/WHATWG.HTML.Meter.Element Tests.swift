import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Meter.Element Tests` {

    @Test(.tags(.`section the-meter-element`)) func `meter has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Meter.Element.tag == "meter")
        #expect(WHATWG.HTML.Meter.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Meter.Element.content.model == .categories([.phrasing]))
    }
}
