extension WHATWG.HTML.AttributionSrc.Attribute {
    @frozen public enum Value: Hashable {

        case boolean(Bool)

        case urls(String)
    }
}
