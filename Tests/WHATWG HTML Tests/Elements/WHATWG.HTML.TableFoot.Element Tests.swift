import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableFoot.Element Tests` {

    @Test(.tags(.`section the-tfoot-element`)) func `tfoot has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableFoot.Element.tag == "tfoot")
        #expect(WHATWG.HTML.TableFoot.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableFoot.Element.content.model == .elements(["tr"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.TableFoot.Element() == .init())
    }
}
