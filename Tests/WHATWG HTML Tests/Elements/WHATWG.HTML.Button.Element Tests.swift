import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Button.Element Tests` {

    @Test(.tags(.`section the-button-element`)) func `button has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Button.Element.tag == "button")
        #expect(WHATWG.HTML.Button.Element.categories == [.flow, .phrasing, .interactive, .palpable])
        #expect(WHATWG.HTML.Button.Element.content.model == .categories([.phrasing]))
    }
}
