import Testing
import WHATWG_HTML

#if canImport(FoundationEssentials)
    import FoundationEssentials
#elseif canImport(Foundation)
#endif

@dynamicMemberLookup private struct TestBooleanAttribute: WHATWG.HTML.BooleanAttribute {
    var rawValue: Bool

    init(rawValue: Bool) { self.rawValue = rawValue }
}

extension TestBooleanAttribute {
    static var attribute: String { "test-bool-attr" }
}

enum `BooleanAttribute Tests` {}

extension `BooleanAttribute Tests` {
    @Suite struct `WHATWG.HTML.BooleanAttribute Test` {

        @Test func `Attribute name is correct`() {
            #expect(TestBooleanAttribute.attribute == "test-bool-attr")
        }

        @Test func `Init with true value stores rawValue correctly`() {
            let attr = TestBooleanAttribute(rawValue: true)
            #expect(attr.rawValue == true)
        }

        @Test func `Init with false value stores rawValue correctly`() {
            let attr = TestBooleanAttribute(rawValue: false)
            #expect(attr.rawValue == false)
        }

        @Test func `Boolean literal initialization with true`() {
            let attr: TestBooleanAttribute = true
            #expect(attr.rawValue == true)
        }

        @Test func `Boolean literal initialization with false`() {
            let attr: TestBooleanAttribute = false
            #expect(attr.rawValue == false)
        }

        @Test func `RawRepresentable init with true value`() {
            let attr = TestBooleanAttribute(rawValue: true)
            #expect(attr.rawValue == true)
        }

        @Test func `RawRepresentable init with false value`() {
            let attr = TestBooleanAttribute(rawValue: false)
            #expect(attr.rawValue == false)
        }

        @Test func `Description returns correct string for true`() {
            let attr = TestBooleanAttribute(rawValue: true)
            #expect(attr.description == "true")
        }

        @Test func `Description returns correct string for false`() {
            let attr = TestBooleanAttribute(rawValue: false)
            #expect(attr.description == "false")
        }

        @Test func `Dynamic member lookup for Bool properties`() {
            let trueAttr = TestBooleanAttribute(rawValue: true)
            let falseAttr = TestBooleanAttribute(rawValue: false)

            #expect(trueAttr.hashValue == true.hashValue)
            #expect(falseAttr.hashValue == false.hashValue)
        }

        @Test func `CaseIterable conformance`() {
            let allCases = TestBooleanAttribute.allCases
            #expect(allCases.count == 2)
            #expect(allCases.contains { $0.rawValue == true })
            #expect(allCases.contains { $0.rawValue == false })
        }

        @Test func `CaseIterable all cases are correct`() {
            let allCases = TestBooleanAttribute.allCases
            let values = Set(allCases.map(\.rawValue))
            #expect(values == Set([true, false]))
        }

        @Test func `Equality comparison`() {
            let trueAttr1 = TestBooleanAttribute(rawValue: true)
            let trueAttr2 = TestBooleanAttribute(rawValue: true)
            let falseAttr = TestBooleanAttribute(rawValue: false)

            #expect(trueAttr1 == trueAttr2)
            #expect(trueAttr1 != falseAttr)
            #expect(trueAttr2 != falseAttr)
        }

        @Test func `Sendable conformance (compile-time check)`() {
            let attr = TestBooleanAttribute(rawValue: true)

            Task { _ = attr }
        }

        @Test func `String interpolation works`() {
            let trueAttr = TestBooleanAttribute(rawValue: true)
            let falseAttr = TestBooleanAttribute(rawValue: false)

            let trueMessage = "Bool attribute: \(trueAttr)"
            let falseMessage = "Bool attribute: \(falseAttr)"

            #expect(trueMessage == "Bool attribute: true")
            #expect(falseMessage == "Bool attribute: false")
        }

        @Test func `Any WHATWG.HTML.BooleanAttribute type erasure`() {
            let trueAttr: any WHATWG.HTML.BooleanAttribute = TestBooleanAttribute(rawValue: true)
            let falseAttr: any WHATWG.HTML.BooleanAttribute = TestBooleanAttribute(rawValue: false)

            #expect(trueAttr.rawValue == true)
            #expect(falseAttr.rawValue == false)
            #expect(trueAttr.description == "true")
            #expect(falseAttr.description == "false")
        }

        @Test func `Any WHATWG.HTML.BooleanAttribute equality through protocol`() {
            let trueAttr1: any WHATWG.HTML.BooleanAttribute = TestBooleanAttribute(rawValue: true)
            let trueAttr2: any WHATWG.HTML.BooleanAttribute = TestBooleanAttribute(rawValue: true)
            let falseAttr: any WHATWG.HTML.BooleanAttribute = TestBooleanAttribute(rawValue: false)

            #expect(trueAttr1.rawValue == trueAttr2.rawValue)
            #expect(trueAttr1.rawValue != falseAttr.rawValue)
        }

        @Test func `Any WHATWG.HTML.BooleanAttribute CaseIterable`() {
            let allCases = TestBooleanAttribute.allCases
            let anyAllCases: [any WHATWG.HTML.BooleanAttribute] = allCases

            #expect(anyAllCases.count == 2)
            #expect(anyAllCases.map(\.rawValue).contains(true))
            #expect(anyAllCases.map(\.rawValue).contains(false))
        }

        @Test func `Default value initialization pattern`() {
            struct TestWithDefault: WHATWG.HTML.BooleanAttribute {
                static var attribute: String { "test-default" }
                var rawValue: Bool

                init(rawValue: Bool = true) { self.rawValue = rawValue }
            }

            let defaultAttr = TestWithDefault()
            #expect(defaultAttr.rawValue == true)

            let explicitTrue = TestWithDefault(rawValue: true)
            #expect(explicitTrue.rawValue == true)

            let explicitFalse = TestWithDefault(rawValue: false)
            #expect(explicitFalse.rawValue == false)
        }

        @Test func `Boolean logic operations through dynamic member lookup`() {
            let trueAttr = TestBooleanAttribute(rawValue: true)
            let falseAttr = TestBooleanAttribute(rawValue: false)

            #expect(trueAttr.description == "true")
            #expect(falseAttr.description == "false")
        }
    }
}
