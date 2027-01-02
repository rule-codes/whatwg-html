import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.DescriptionDetails.Element Tests` {

    @Test(.tags(.`section the-dd-element`)) func `dd has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.DescriptionDetails.Element.tag == "dd")
        #expect(WHATWG.HTML.DescriptionDetails.Element.categories.isEmpty)
        #expect(WHATWG.HTML.DescriptionDetails.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.DescriptionDetails.Element() == .init())
    }
}
