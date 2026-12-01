import Testing
import WHATWG_HTML

enum `Input.Reset Tests` {}

extension `Input.Reset Tests` {
    @Suite struct `Input.Reset Test` {
        @Test func `a reset button has no required attribute`() {
            let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Reset()).children.map(\.label)
            #expect(!labels.contains("required"))
        }
    }
}
