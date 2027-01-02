import Testing
import WHATWG_HTML

#if canImport(FoundationEssentials)
    import FoundationEssentials
#elseif canImport(Foundation)
#endif

enum `Contenteditable Tests` {}

extension `Contenteditable Tests` {
    @Suite struct `Contenteditable Test` {
        @Test func `A boolean literal gives true or false`() {
            let on: WHATWG.HTML.Contenteditable.Attribute = true
            let off: WHATWG.HTML.Contenteditable.Attribute = false
            #expect(on == .true)
            #expect(off == .false)
        }

        @Test(.tags(.`section contenteditable`)) func `Contenteditable attribute should be contenteditable`() {
            #expect(WHATWG.HTML.Contenteditable.Attribute.attribute == "contenteditable")
        }

        @Test(
            .tags(.`section contenteditable`),
            arguments: WHATWG.HTML.Contenteditable.Attribute.allCases
        ) func `Contenteditable cases description should match the spec`(contenteditable: WHATWG.HTML.Contenteditable.Attribute) {
            switch contenteditable {
            case .true: #expect(contenteditable.description == "true")
            case .false: #expect(contenteditable.description == "false")
            case .plaintextOnly: #expect(contenteditable.description == "plaintext-only")
            case .empty: #expect(contenteditable.description.isEmpty)
            default: ()
            }
        }

        @Test(.tags(.`section contenteditable`)) func `Contenteditable should conform to CaseIterable`() {
            #expect(WHATWG.HTML.Contenteditable.Attribute.allCases.count == 4)
            #expect(WHATWG.HTML.Contenteditable.Attribute.allCases.contains(.true))
            #expect(WHATWG.HTML.Contenteditable.Attribute.allCases.contains(.false))
            #expect(WHATWG.HTML.Contenteditable.Attribute.allCases.contains(.plaintextOnly))
            #expect(WHATWG.HTML.Contenteditable.Attribute.allCases.contains(.empty))
        }

        @Test(.tags(.`section contenteditable`), arguments: WHATWG.HTML.Contenteditable.Attribute.allCases)
        func `Contenteditable rawValue should match description`(
            contenteditable: WHATWG.HTML.Contenteditable.Attribute
        ) {
            #expect(contenteditable.rawValue == contenteditable.description)
        }

        @Test(
            .tags(.`section contenteditable`),
            arguments: [
                ("true", WHATWG.HTML.Contenteditable.Attribute.true),
                ("false", WHATWG.HTML.Contenteditable.Attribute.false),
                ("plaintext-only", WHATWG.HTML.Contenteditable.Attribute.plaintextOnly),
            ]
        ) func `Contenteditable should be initializable from rawValue`(
            input: String,
            expected: WHATWG.HTML.Contenteditable.Attribute?
        ) {
            #expect(WHATWG.HTML.Contenteditable.Attribute(rawValue: input) == expected)
        }
    }
}
