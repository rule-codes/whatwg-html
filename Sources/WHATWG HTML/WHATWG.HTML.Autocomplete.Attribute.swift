extension WHATWG.HTML.Autocomplete {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Autocomplete.Attribute {

    @inlinable public static var attribute: String { "autocomplete" }
}

extension WHATWG.HTML.Autocomplete.Attribute: ExpressibleByBooleanLiteral {
    public init(booleanLiteral value: BooleanLiteralType) {
        switch value {
        case true: self = .on
        case false: self = .off
        }
    }
}

extension WHATWG.HTML.Autocomplete.Attribute {
    @inlinable public static var on: Self { "on" }
    @inlinable public static var off: Self { "off" }
}

extension WHATWG.HTML.Autocomplete.Attribute: ExpressibleByArrayLiteral {
    public init(arrayLiteral elements: String...) {
        self = .init(value: elements.joined(separator: " "))
    }
}

extension WHATWG.HTML.Autocomplete.Attribute {

    public init(_ tokens: [Token]) {
        var value = ""
        for token in tokens {
            if !value.isEmpty {
                value.append(" ")
            }
            value += token.value
        }
        self.init(value: value)
    }

    public init(_ tokens: Token...) { self.init(tokens) }
}

extension WHATWG.HTML.Autocomplete.Attribute {

    public static func shipping(_ detailToken: Token.Address) -> WHATWG.HTML.Autocomplete.Attribute {
        return WHATWG.HTML.Autocomplete.Attribute(
            value: Token.grouping(.shipping).value + " " + Token.address(detailToken).value
        )
    }

    public static func billing(_ detailToken: Token.Address) -> WHATWG.HTML.Autocomplete.Attribute {
        return WHATWG.HTML.Autocomplete.Attribute(
            value: Token.grouping(.billing).value + " " + Token.address(detailToken).value
        )
    }

    public static func contact(
        _ recipientType: RecipientType,
        _ contactToken: Token.DigitalContact
    ) -> WHATWG.HTML.Autocomplete.Attribute {
        return WHATWG.HTML.Autocomplete.Attribute(
            value: Token.recipientType(recipientType).value + " " + Token.contact(contactToken).value
        )
    }

    public static func section(
        _ name: String,
        _ tokens: WHATWG.HTML.Autocomplete.Attribute.Token...
    ) -> WHATWG.HTML.Autocomplete.Attribute {
        var value = Token.section(name).value
        for token in tokens {
            value += " "
            value += token.value
        }
        return WHATWG.HTML.Autocomplete.Attribute(value: value)
    }
}

extension WHATWG.HTML.Autocomplete.Attribute {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {

    public var value: String {
        switch self {
        case .section(let name): return "section-\(name)"
        case .grouping(let identifier): return Self.serialized(identifier)
        case .recipientType(let type): return Self.serialized(type)
        case .name(let token): return Self.serialized(token)
        case .address(let token): return Self.serialized(token)
        case .payment(let token): return Self.serialized(token)
        case .contact(let token): return Self.serialized(token)
        case .other(let token): return Self.serialized(token)
        case .webauthn: return "webauthn"
        }
    }

    private static func serialized<Value: RawRepresentable>(_ value: Value) -> String where Value.RawValue == String {
        value.rawValue
    }
}

extension WHATWG.HTML.Autocomplete.Attribute {
}

extension WHATWG.HTML.Autocomplete.Attribute {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {
}

extension WHATWG.HTML.Autocomplete.Attribute.Token {
}
