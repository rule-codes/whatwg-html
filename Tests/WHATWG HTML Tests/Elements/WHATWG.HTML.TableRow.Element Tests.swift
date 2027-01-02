import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableRow.Element Tests` {

    @Test(.tags(.`section the-tr-element`)) func `tr has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableRow.Element.tag == "tr")
        #expect(WHATWG.HTML.TableRow.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableRow.Element.content.model == .elements(["td", "th"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.TableRow.Element() == .init())
    }
}
