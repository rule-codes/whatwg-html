import Testing
import WHATWG_HTML

#if canImport(FoundationEssentials)
    import FoundationEssentials
#elseif canImport(Foundation)
#endif

private struct TestAttribute: WHATWG.HTML.Attribute {
    let value: String

    init(_ value: String) { self.value = value }
}

extension TestAttribute {
    static var attribute: String { "test-attribute" }

    var serialized: String? { value }
}

private struct NumericTestAttribute: WHATWG.HTML.Attribute {
    let value: Int

    init(_ value: Int) { self.value = value }
}

extension NumericTestAttribute {
    static var attribute: String { "numeric-test" }

    var serialized: String? { String(value) }
}

enum `Attribute Tests` {}

extension `Attribute Tests` {
    @Suite struct `Attribute Protocol Tests` {

        @Test func `Attribute has correct static attribute name`() {
            #expect(TestAttribute.attribute == "test-attribute")
            #expect(NumericTestAttribute.attribute == "numeric-test")
        }

        @Test func `Attribute is Sendable`() {
            let attr = TestAttribute("test")

            Task { _ = attr }
        }

        @Test func `Attribute supports equality comparison`() {
            let attr1 = TestAttribute("same")
            let attr2 = TestAttribute("same")
            let attr3 = TestAttribute("different")

            #expect(attr1 == attr2)
            #expect(attr1 != attr3)

            let numAttr1 = NumericTestAttribute(42)
            let numAttr2 = NumericTestAttribute(42)
            let numAttr3 = NumericTestAttribute(24)

            #expect(numAttr1 == numAttr2)
            #expect(numAttr1 != numAttr3)
        }
    }
}

extension `Attribute Tests`.`Attribute Protocol Tests` {
    @Test func `numbers and text held in variables are taken as they are`() {
        let number = 2.5
        let text = "t"
        #expect(WHATWG.HTML.High.Attribute(number).value == 2.5)
        #expect(WHATWG.HTML.Low.Attribute(number).value == 2.5)
        #expect(WHATWG.HTML.Optimum.Attribute(number).value == 2.5)
        #expect(WHATWG.HTML.For.Attribute(text).rawValue == "t")
        #expect(WHATWG.HTML.Wrap.Attribute(text).rawValue == "t")
        #expect(WHATWG.HTML.Xmlns.Attribute(text).rawValue == "t")
        #expect(WHATWG.HTML.Elementtiming.Attribute.Category(text).value == "t")
    }

    @Test func `a form's attributes are set one at a time`() {
        var form = WHATWG.HTML.Form.Attribute()
        form.enctype("text/plain")
        form.novalidate(.init())
        form.target(.blank)
        #expect(form == .init(enctype: "text/plain", novalidate: .init(), target: .blank))
    }
}
