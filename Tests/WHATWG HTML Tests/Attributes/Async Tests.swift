import Testing
import WHATWG_HTML

enum `Async Tests` {}

extension `Async Tests` {
    @Suite struct `Async Test` {
        @Test(.tags(.`section the-script-element`)) func `Async attribute should be async`() {
            #expect(WHATWG.HTML.Async.Attribute.attribute == "async")
        }
    }
}
