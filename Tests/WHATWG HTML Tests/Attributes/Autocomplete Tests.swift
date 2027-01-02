import Testing
import WHATWG_HTML

enum `Autocomplete Tests` {}

extension `Autocomplete Tests` {
    @Suite struct `Autocomplete Test` {
        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `Autocomplete attribute should be autocomplete`() {
            #expect(WHATWG.HTML.Autocomplete.Attribute.attribute == "autocomplete")
        }

        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `Autocomplete convenience properties`() {
            #expect(WHATWG.HTML.Autocomplete.Attribute.on.rawValue == "on")
            #expect(WHATWG.HTML.Autocomplete.Attribute.off.rawValue == "off")
        }

        @Test func `Autocomplete boolean literal`() {
            let onValue: WHATWG.HTML.Autocomplete.Attribute = true
            let offValue: WHATWG.HTML.Autocomplete.Attribute = false
            #expect(onValue.rawValue == "on")
            #expect(offValue.rawValue == "off")
        }

        @Test func `Autocomplete array literal`() {
            let autocomplete: WHATWG.HTML.Autocomplete.Attribute = ["email", "username"]
            #expect(autocomplete.rawValue == "email username")
        }

        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `Autocomplete token support`() {
            let nameToken = WHATWG.HTML.Autocomplete.Attribute.Token.name(.givenName)
            let addressToken = WHATWG.HTML.Autocomplete.Attribute.Token.address(.streetAddress)
            let autocomplete = WHATWG.HTML.Autocomplete.Attribute(nameToken, addressToken)
            #expect(autocomplete.rawValue == "given-name street-address")
        }

        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `payment and other tokens are written as the standard spells them`() {
            #expect(WHATWG.HTML.Autocomplete.Attribute(.payment(.ccNumber)).rawValue == "cc-number")
            #expect(WHATWG.HTML.Autocomplete.Attribute(.other(.oneTimeCode)).rawValue == "one-time-code")
        }

        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`)) func `Autocomplete shipping and billing helpers`() {
            let shipping = WHATWG.HTML.Autocomplete.Attribute.shipping(.streetAddress)
            let billing = WHATWG.HTML.Autocomplete.Attribute.billing(.postalCode)
            #expect(shipping.rawValue == "shipping street-address")
            #expect(billing.rawValue == "billing postal-code")
        }

        @Test(.tags(.`section autofilling-form-controls:-the-autocomplete-attribute`))
        func `the grouping identifiers are shipping and billing`() {
            let groups: [WHATWG.HTML.Autocomplete.Attribute.GroupingIdentifier] = [.shipping, .billing]
            #expect(groups.map(\.rawValue) == ["shipping", "billing"])
        }
    }
}
