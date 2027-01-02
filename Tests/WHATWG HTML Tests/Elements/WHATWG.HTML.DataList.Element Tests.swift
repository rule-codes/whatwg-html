import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.DataList.Element Tests` {

    @Test(.tags(.`section the-datalist-element`)) func `datalist has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.DataList.Element.tag == "datalist")
        #expect(WHATWG.HTML.DataList.Element.categories == [.flow, .phrasing])
        #expect(WHATWG.HTML.DataList.Element.content.model == .elements(["option"], categories: [.phrasing, .`script-supporting`]))
        #expect(WHATWG.HTML.DataList.Element() == .init())
    }
}
