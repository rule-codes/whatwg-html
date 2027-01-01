import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Canvas.Element Tests` {

    @Test(.tags(.`section the-canvas-element`)) func `canvas has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Canvas.Element.tag == "canvas")
        #expect(WHATWG.HTML.Canvas.Element.categories == [.flow, .phrasing, .embedded, .palpable])
        #expect(WHATWG.HTML.Canvas.Element.content.model == .transparent)
    }
}
