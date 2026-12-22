extension WHATWG.HTML.Autocomplete.Attribute {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Token {

        case section(String)

        case grouping(GroupingIdentifier)

        case recipientType(RecipientType)

        case name(WHATWG.HTML.Autocomplete.Attribute.Token.Name)

        case address(Address)

        case payment(Payment)

        case contact(DigitalContact)

        case other(Other)

        case webauthn
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.Token: Swift.Sendable {}
extension WHATWG.HTML.Autocomplete.Attribute.Token: Swift.Equatable {}
extension WHATWG.HTML.Autocomplete.Attribute.Token: Swift.Hashable {}
