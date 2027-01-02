import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.FigureCaption.Element Tests` {

    @Test(.tags(.`section the-figcaption-element`)) func `figcaption has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.FigureCaption.Element.tag == "figcaption")
        #expect(WHATWG.HTML.FigureCaption.Element.categories.isEmpty)
        #expect(WHATWG.HTML.FigureCaption.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.FigureCaption.Element() == .init())
    }
}
