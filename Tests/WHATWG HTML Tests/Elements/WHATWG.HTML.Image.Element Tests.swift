import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Image.Element Tests` {

    @Test(.tags(.`section the-img-element`)) func `img has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Image.Element.tag == "img")
        #expect(WHATWG.HTML.Image.Element.categories == [.flow, .phrasing, .embedded, .palpable])
        #expect(WHATWG.HTML.Image.Element.content.model == .nothing)
    }
}
