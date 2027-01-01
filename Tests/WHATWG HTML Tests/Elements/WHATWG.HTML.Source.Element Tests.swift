import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Source.Element Tests` {

    @Test(.tags(.`section the-source-element`)) func `source has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Source.Element.tag == "source")
        #expect(WHATWG.HTML.Source.Element.categories.isEmpty)
        #expect(WHATWG.HTML.Source.Element.content.model == .nothing)
    }
}
