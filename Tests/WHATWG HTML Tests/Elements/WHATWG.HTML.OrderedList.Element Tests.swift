import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.OrderedList.Element Tests` {

    @Test(.tags(.`section the-ol-element`)) func `ol has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.OrderedList.Element.tag == "ol")
        #expect(WHATWG.HTML.OrderedList.Element.categories == [.flow])
        #expect(WHATWG.HTML.OrderedList.Element.content.model == .elements(["li"], categories: [.`script-supporting`]))
    }
}
