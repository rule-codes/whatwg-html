import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Del.Element Tests` {

    @Test(.tags(.`section the-del-element`)) func `del has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Del.Element.tag == "del")
        #expect(WHATWG.HTML.Del.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Del.Element.content.model == .transparent)
    }
}
