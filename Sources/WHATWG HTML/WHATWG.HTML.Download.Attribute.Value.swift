extension WHATWG.HTML.Download.Attribute {
    @frozen public enum Value: Sendable, Hashable {

        case boolean(Bool)

        case withFilename(String)
    }
}
