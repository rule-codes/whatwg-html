extension WHATWG.HTML.Autocomplete.Attribute.Token {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Name: String {

        case name

        case honorificPrefix = "honorific-prefix"

        case givenName = "given-name"

        case additionalName = "additional-name"

        case familyName = "family-name"

        case honorificSuffix = "honorific-suffix"

        case nickname

        case username

        case organizationTitle = "organization-title"

        case organization
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.Token.Name: Swift.Sendable {}
