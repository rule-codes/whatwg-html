import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableColumnGroup.Element Tests` {

    @Test(.tags(.`section the-colgroup-element`)) func `colgroup has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableColumnGroup.Element.tag == "colgroup")
        #expect(WHATWG.HTML.TableColumnGroup.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableColumnGroup.Element.content.model == .elements(["col", "template"], categories: []))
    }
}
