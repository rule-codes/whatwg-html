import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.InsertedText.Element Tests` {

    @Test(.tags(.`section the-ins-element`)) func `ins has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.InsertedText.Element.tag == "ins")
        #expect(WHATWG.HTML.InsertedText.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.InsertedText.Element.content.model == .transparent)
    }
}
