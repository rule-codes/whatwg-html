import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableColumn.Element Tests` {

    @Test(.tags(.`section the-col-element`)) func `col has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableColumn.Element.tag == "col")
        #expect(WHATWG.HTML.TableColumn.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableColumn.Element.content.model == .nothing)
    }
}
