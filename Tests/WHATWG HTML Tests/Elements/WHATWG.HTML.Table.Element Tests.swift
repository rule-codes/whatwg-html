import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.Table.Element Tests` {

    @Test(.tags(.`section the-table-element`)) func `table has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Table.Element.tag == "table")
        #expect(WHATWG.HTML.Table.Element.categories == [.flow, .palpable])
        #expect(WHATWG.HTML.Table.Element.content.model == .elements(["caption", "colgroup", "thead", "tbody", "tr", "tfoot"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.Table.Element() == .init())
    }
}
