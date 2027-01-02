import Testing
import WHATWG_HTML

enum `Scope Tests` {}

extension `Scope Tests` {
    @Suite struct `Scope Test` {
        @Test(.tags(.`section the-th-element`)) func `Scope attribute should be scope`() {
            #expect(WHATWG.HTML.Scope.Attribute.attribute == "scope")
        }
    }
}
