import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.UnorderedList.Element Tests` {

    @Test(.tags(.`section the-ul-element`)) func `ul has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.UnorderedList.Element.tag == "ul")
        #expect(WHATWG.HTML.UnorderedList.Element.categories == [.flow])
        #expect(WHATWG.HTML.UnorderedList.Element.content.model == .elements(["li"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.UnorderedList.Element() == .init())
    }
}
