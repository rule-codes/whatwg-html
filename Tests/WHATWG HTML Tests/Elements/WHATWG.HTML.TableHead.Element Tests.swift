import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableHead.Element Tests` {

    @Test(.tags(.`section the-thead-element`)) func `thead has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableHead.Element.tag == "thead")
        #expect(WHATWG.HTML.TableHead.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableHead.Element.content.model == .elements(["tr"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.TableHead.Element() == .init())
    }
}
