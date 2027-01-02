import Testing
import WHATWG_HTML

enum `List Tests` {}

extension `List Tests` {
    @Suite struct `List Test` {
        @Test(.tags(.`section the-list-attribute`)) func `List attribute should be list`() {
            #expect(WHATWG.HTML.List.Attribute.attribute == "list")
        }
    }
}
