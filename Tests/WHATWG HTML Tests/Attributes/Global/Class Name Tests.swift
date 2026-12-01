import Testing
import WHATWG_HTML

enum `Class Name Tests` {}

extension `Class Name Tests` {
    @Suite struct `Class Name Test` {
        @Test func `a class name is one token`() {
            #expect(WHATWG.HTML.Class.Name(rawValue: "row")?.rawValue == "row")
            #expect(WHATWG.HTML.Class.Name(rawValue: "") == nil)
            #expect(WHATWG.HTML.Class.Name(rawValue: "a b") == nil)
            #expect(WHATWG.HTML.Class.Name(rawValue: "a\tb") == nil)
        }

        @Test func `names join into one class attribute and split back`() {
            let names: [WHATWG.HTML.Class.Name] = ["row", "on"]
            let attribute = WHATWG.HTML.Class.Attribute(names)
            #expect(attribute.rawValue == "row on")
            #expect(attribute.names == names)
        }
    }
}
