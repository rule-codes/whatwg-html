import Testing
import WHATWG_HTML

enum `frame Frame Tests` {}

extension `frame Frame Tests` {
    @Suite struct `Frame Test` {
        @Test(.tags(.`section frames`)) func `frame is an obsolete element, in no content category`() {
            #expect(WHATWG.HTML.Frame.Element.tag == "frame")
            #expect(WHATWG.HTML.Frame.Element.categories.isEmpty)
        }

        @Test func `frame is void and holds nothing`() {
            #expect(WHATWG.HTML.Frame.Element.content == .init(model: .nothing))
        }
    }
}
