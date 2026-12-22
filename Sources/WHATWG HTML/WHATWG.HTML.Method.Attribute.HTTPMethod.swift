extension WHATWG.HTML.Method.Attribute {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum HTTPMethod: String {

        case get

        case post

        case dialog
    }
}

extension WHATWG.HTML.Method.Attribute.HTTPMethod: Swift.Sendable {}
