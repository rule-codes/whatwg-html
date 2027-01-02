import Testing
import WHATWG_HTML

enum `Loop Tests` {}

extension `Loop Tests` {
    @Suite struct `Loop Test` {
        @Test(.tags(.`section offsets-into-the-media-resource`)) func `Loop attribute should be loop`() {
            #expect(WHATWG.HTML.Loop.Attribute.attribute == "loop")
        }
    }
}
