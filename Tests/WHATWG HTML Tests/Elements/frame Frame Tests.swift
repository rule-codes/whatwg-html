import Testing
import WHATWG_HTML

enum `frame Frame Tests` {}

extension `frame Frame Tests` {
    @Suite struct `Frame Test` {
        @Test func `frame is void and holds nothing`() {
            #expect(WHATWG.HTML.Frame.Element.content == .init(model: .nothing))
        }
    }
}
