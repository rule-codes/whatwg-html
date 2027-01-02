import Testing
import WHATWG_HTML

@Suite struct `WHATWG.HTML.TableBody.Element Tests` {

    @Test(.tags(.`section the-tbody-element`)) func `tbody has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.TableBody.Element.tag == "tbody")
        #expect(WHATWG.HTML.TableBody.Element.categories.isEmpty)
        #expect(WHATWG.HTML.TableBody.Element.content.model == .elements(["tr"], categories: [.`script-supporting`]))
        #expect(WHATWG.HTML.TableBody.Element() == .init())
    }
}
