import Testing
import WHATWG_HTML

enum `param Object Parameter Tests` {}

extension `param Object Parameter Tests` {
    @Suite struct `Object Parameter Test` {
        @Test func `param is void and holds nothing`() {
            #expect(WHATWG.HTML.Param.Element.content == .init(model: .nothing))
        }
    }
}
