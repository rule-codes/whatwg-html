extension WHATWG.HTML.Autocomplete.Attribute {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum GroupingIdentifier: String {

        case shipping

        case billing
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.GroupingIdentifier: Swift.Sendable {}
