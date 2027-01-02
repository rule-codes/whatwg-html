import Testing
import WHATWG_HTML

enum `Cite Tests` {}

extension `Cite Tests` {
    @Suite struct `Cite Test` {
        @Test(.tags(.`section the-blockquote-element`)) func `Cite attribute should be cite`() {
            #expect(WHATWG.HTML.Cite.Attribute.attribute == "cite")
        }
    }
}
