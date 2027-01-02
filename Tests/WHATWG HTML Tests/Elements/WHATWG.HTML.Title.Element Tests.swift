import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Title.Element Tests` {

    @Test(.tags(.`section the-title-element`)) func `title has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Title.Element.tag == "title")
        #expect(WHATWG.HTML.Title.Element.categories == [.metadata])
        #expect(WHATWG.HTML.Title.Element.content.model == .text)
        #expect(WHATWG.HTML.Title.Element() == .init())
    }
}
