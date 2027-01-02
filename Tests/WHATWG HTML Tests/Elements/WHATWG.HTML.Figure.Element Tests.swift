import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Figure.Element Tests` {

    @Test(.tags(.`section the-figure-element`)) func `figure has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Figure.Element.tag == "figure")
        #expect(WHATWG.HTML.Figure.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Figure.Element.content.model == .elements(["figcaption"], categories: [.flow]))
        #expect(WHATWG.HTML.Figure.Element() == .init())
    }
}
