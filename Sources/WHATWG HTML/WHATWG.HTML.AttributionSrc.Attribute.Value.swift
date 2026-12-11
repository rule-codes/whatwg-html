extension WHATWG.HTML.AttributionSrc.Attribute {
    @frozen public enum Value: Sendable, Hashable {

        case boolean(Bool)

        case urls(String)
    }
}
