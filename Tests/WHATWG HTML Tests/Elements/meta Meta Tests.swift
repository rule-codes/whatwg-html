import Testing
import WHATWG_HTML

enum `meta Meta Tests` {}

extension `meta Meta Tests` {
    @Suite struct `Meta Test` {
        @Test func `an Open Graph tag is written into property, not name`() {
            let meta = WHATWG.HTML.Meta.Element.openGraph(property: "og:title", content: "Home")
            #expect(meta.property?.rawValue == "og:title")
            #expect(meta.name == nil)
            #expect(WHATWG.HTML.Meta.Property.Attribute.attribute == "property")
        }
    }
}
