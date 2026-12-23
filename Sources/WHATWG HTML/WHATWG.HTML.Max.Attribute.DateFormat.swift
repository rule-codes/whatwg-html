import ISO_8601_1

extension WHATWG.HTML.Max.Attribute {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum DateFormat {

        case fullDate

        case month

        case week

        case time

        case dateTimeLocal
    }
}

extension WHATWG.HTML.Max.Attribute.DateFormat: Swift.Sendable {}
