import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.KeyboardInput.Element Tests` {

    @Test(.tags(.`section the-kbd-element`)) func `kbd has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.KeyboardInput.Element.tag == "kbd")
        #expect(WHATWG.HTML.KeyboardInput.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.KeyboardInput.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.KeyboardInput.Element() == .init())
    }
}
