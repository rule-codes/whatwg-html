import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Ruby.Element Tests` {

    @Test(.tags(.`section the-ruby-element`)) func `ruby has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Ruby.Element.tag == "ruby")
        #expect(WHATWG.HTML.Ruby.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Ruby.Element.content.model == .elements(["rt", "rp"], categories: [.phrasing]))
        #expect(WHATWG.HTML.Ruby.Element() == .init())
    }
}
