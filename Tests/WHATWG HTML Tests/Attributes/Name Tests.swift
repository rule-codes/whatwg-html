import Testing
import WHATWG_HTML

enum `Name Tests` {}

extension `Name Tests` {
    @Suite struct `Name Test` {
        @Test(.tags(.`section naming-form-controls:-the-name-attribute`)) func `Name attribute should be name`() {
            #expect(WHATWG.HTML.Name.Attribute.attribute == "name")
        }
    }
}
