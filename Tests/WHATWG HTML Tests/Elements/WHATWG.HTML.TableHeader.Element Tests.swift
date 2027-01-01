import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableHeader.Element Tests` {

    @Test(.tags(.`section the-th-element`)) func `th has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableHeader.Element.tag == "th")
        #expect(WHATWG.HTML.TableHeader.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableHeader.Element.content.model == .categories([.flow]))
    }
}
