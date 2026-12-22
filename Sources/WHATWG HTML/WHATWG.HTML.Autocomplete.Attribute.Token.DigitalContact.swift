extension WHATWG.HTML.Autocomplete.Attribute.Token {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum DigitalContact: String {

        case tel

        case telCountryCode = "tel-country-code"

        case telNational = "tel-national"

        case telAreaCode = "tel-area-code"

        case telLocal = "tel-local"

        case telLocalPrefix = "tel-local-prefix"

        case telLocalSuffix = "tel-local-suffix"

        case telExtension = "tel-extension"

        case email

        case impp
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.Token.DigitalContact: Swift.Sendable {}
