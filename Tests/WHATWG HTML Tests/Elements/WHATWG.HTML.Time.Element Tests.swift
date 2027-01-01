import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Time.Element Tests` {

    @Test(.tags(.`section the-time-element`)) func `time has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Time.Element.tag == "time")
        #expect(WHATWG.HTML.Time.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Time.Element.content.model == .categories([.phrasing]))
    }
}
