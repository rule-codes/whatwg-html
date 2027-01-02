import Testing
import WHATWG_HTML

#if canImport(FoundationEssentials)
    import FoundationEssentials
#elseif canImport(Foundation)
#endif

enum `Spellcheck Tests` {}

extension `Spellcheck Tests` {
    @Suite struct `Spellcheck Test` {
        @Test(.tags(.`section spelling-and-grammar-checking`)) func `Spellcheck attribute should be spellcheck`() {
            #expect(WHATWG.HTML.Spellcheck.Attribute.attribute == "spellcheck")
        }

        @Test(
            .tags(.`section spelling-and-grammar-checking`),
            arguments: WHATWG.HTML.Spellcheck.Attribute.allCases
        )
        func `Spellcheck cases description should match the spec`(spellcheck: WHATWG.HTML.Spellcheck.Attribute) {
            switch spellcheck.rawValue {
            case true: #expect(spellcheck.description == "true")
            case false: #expect(spellcheck.description == "false")
            }
        }

        @Test(.tags(.`section spelling-and-grammar-checking`)) func `Spellcheck should conform to CaseIterable`() {
            #expect(WHATWG.HTML.Spellcheck.Attribute.allCases.count == 2)
            #expect(WHATWG.HTML.Spellcheck.Attribute.allCases.contains(true))
            #expect(WHATWG.HTML.Spellcheck.Attribute.allCases.contains(false))
        }
    }
}
