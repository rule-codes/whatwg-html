import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Mark.Element Tests` {

    @Test(.tags(.`section the-mark-element`)) func `mark has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Mark.Element.tag == "mark")
        #expect(WHATWG.HTML.Mark.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Mark.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Mark.Element() == .init())
    }
}
