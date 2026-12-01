import Testing
import WHATWG_HTML

enum `Input.Submit Tests` {}

extension `Input.Submit Tests` {
    @Suite struct `Input.Submit Test` {
        @Test func `a submit button has no required attribute`() {
            let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Submit()).children.map(\.label)
            #expect(!labels.contains("required"))
        }
    }
}
