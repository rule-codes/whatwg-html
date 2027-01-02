import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.UnarticulatedAnnotation.Element Tests` {

    @Test(.tags(.`section the-u-element`)) func `u has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.UnarticulatedAnnotation.Element.tag == "u")
        #expect(WHATWG.HTML.UnarticulatedAnnotation.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.UnarticulatedAnnotation.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.UnarticulatedAnnotation.Element() == .init())
    }
}
