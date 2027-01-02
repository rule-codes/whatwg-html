extension WHATWG.HTML.Autocomplete.Attribute {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum RecipientType: String {

        case home

        case work

        case mobile

        case fax

        case pager
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.RecipientType: Swift.Sendable {}
