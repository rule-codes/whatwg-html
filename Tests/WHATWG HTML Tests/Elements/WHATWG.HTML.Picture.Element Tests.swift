import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Picture.Element Tests` {

    @Test(.tags(.`section the-picture-element`)) func `picture has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Picture.Element.tag == "picture")
        #expect(WHATWG.HTML.Picture.Element.categories == [.flow, .phrasing, .embedded, .palpable])
        #expect(WHATWG.HTML.Picture.Element.content.model == .elements(["source", "img"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.Picture.Element() == .init())
    }
}
