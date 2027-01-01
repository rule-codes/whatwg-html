import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Output.Element Tests` {

    @Test(.tags(.`section the-output-element`)) func `output has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Output.Element.tag == "output")
        #expect(WHATWG.HTML.Output.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Output.Element.content.model == .categories([.phrasing]))
    }
}
