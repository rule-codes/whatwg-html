import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableDataCell.Element Tests` {

    @Test(.tags(.`section the-td-element`)) func `td has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableDataCell.Element.tag == "td")
        #expect(WHATWG.HTML.TableDataCell.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableDataCell.Element.content.model == .categories([.flow]))
    }
}
