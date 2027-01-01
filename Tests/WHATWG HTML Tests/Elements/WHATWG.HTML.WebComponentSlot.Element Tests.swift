import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.WebComponentSlot.Element Tests` {

    @Test(.tags(.`section the-slot-element`)) func `slot has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.WebComponentSlot.Element.tag == "slot")
        #expect(WHATWG.HTML.WebComponentSlot.Element.categories == [.flow, .phrasing])
        #expect(WHATWG.HTML.WebComponentSlot.Element.content.model == .transparent)
    }
}
