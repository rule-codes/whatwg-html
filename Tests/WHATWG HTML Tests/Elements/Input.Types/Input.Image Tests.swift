import Testing
import WHATWG_HTML

enum `Input.Image Tests` {}

extension `Input.Image Tests` {
    @Suite struct `Input.Image Test` {
        @Test func `an image button has no required attribute`() {
            let labels = Mirror(reflecting: WHATWG.HTML.Input.Element.Image(src: "a.png")).children.map(\.label)
            #expect(!labels.contains("required"))
        }
    }
}
