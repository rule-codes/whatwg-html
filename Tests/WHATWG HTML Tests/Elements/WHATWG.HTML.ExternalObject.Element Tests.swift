import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.ExternalObject.Element Tests` {

    @Test(.tags(.`section the-object-element`)) func `object has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.ExternalObject.Element.tag == "object")
        #expect(WHATWG.HTML.ExternalObject.Element.categories == [.flow, .phrasing, .embedded, .palpable])
        #expect(WHATWG.HTML.ExternalObject.Element.content.model == .transparent)
    }
}
