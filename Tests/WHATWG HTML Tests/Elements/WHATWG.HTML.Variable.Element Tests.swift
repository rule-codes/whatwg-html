import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Variable.Element Tests` {

    @Test(.tags(.`section the-var-element`)) func `var has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Variable.Element.tag == "var")
        #expect(WHATWG.HTML.Variable.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Variable.Element.content.model == .categories([.phrasing]))
        #expect(WHATWG.HTML.Variable.Element() == .init())
    }
}
