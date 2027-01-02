import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.StrongImportance.Element Tests` {

    @Test(.tags(.`section the-strong-element`)) func `strong has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.StrongImportance.Element.tag == "strong")
        #expect(WHATWG.HTML.StrongImportance.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.StrongImportance.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.StrongImportance.Element() == .init())
    }
}
