import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.DescriptionList.Element Tests` {

    @Test(.tags(.`section the-dl-element`)) func `dl has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.DescriptionList.Element.tag == "dl")
        #expect(WHATWG.HTML.DescriptionList.Element.categories == [.flow])
        #expect(WHATWG.HTML.DescriptionList.Element.content.model == .elements(["dt", "dd", "div"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.DescriptionList.Element() == .init())
    }
}
