import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Link.Element Tests` {

    @Test(.tags(.`section the-link-element`)) func `link has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Link.Element.tag == "link")
        #expect(WHATWG.HTML.Link.Element.categories == [.metadata])
        #expect(WHATWG.HTML.Link.Element.content.model == .nothing)
    }
}
