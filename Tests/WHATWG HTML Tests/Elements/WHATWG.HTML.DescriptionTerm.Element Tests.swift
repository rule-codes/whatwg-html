import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.DescriptionTerm.Element Tests` {

    @Test(.tags(.`section the-dt-element`)) func `dt has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.DescriptionTerm.Element.tag == "dt")
        #expect(WHATWG.HTML.DescriptionTerm.Element.categories.isEmpty)
        #expect(WHATWG.HTML.DescriptionTerm.Element.content.model == .categories([.flow]))
        #expect(WHATWG.HTML.DescriptionTerm.Element() == .init())
    }
}
