import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `Class Name Tests` {}

extension `Class Name Tests` {
    @Suite struct `Class Name Test` {
        @Test(.tags(.`section global-attributes`)) func `a class name is one token`() {
            #expect(WHATWG.HTML.Class.Name(rawValue: "row")?.rawValue == "row")
            #expect(WHATWG.HTML.Class.Name(rawValue: "") == nil)
            #expect(WHATWG.HTML.Class.Name(rawValue: "a b") == nil)
            #expect(WHATWG.HTML.Class.Name(rawValue: "a\tb") == nil)
        }

        @Test(.tags(.`section global-attributes`), .hang) func `an empty literal or one with white space stops the program`() async {
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Class.Name(stringLiteral: "") }
            await #expect(processExitsWith: .failure) { _ = WHATWG.HTML.Class.Name(stringLiteral: "a b") }
        }

        @Test(.tags(.`section global-attributes`)) func `names are split at white space of every kind and length`() {
            let attribute = WHATWG.HTML.Class.Attribute(value: " \t\u{E9}t\u{E9}\n\r\u{C}b  c ")
            #expect(attribute.names == ["\u{E9}t\u{E9}", "b", "c"])
            #expect(WHATWG.HTML.Class.Attribute(value: " \n").names.isEmpty)
        }

        @Test(.tags(.`section global-attributes`)) func `names join into one class attribute and split back`() {
            let names: [WHATWG.HTML.Class.Name] = ["row", "on"]
            let attribute = WHATWG.HTML.Class.Attribute(names)
            #expect(attribute.rawValue == "row on")
            #expect(attribute.names == names)
        }
    }
}
