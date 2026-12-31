extension WHATWG.HTML.Download.Attribute {
    @frozen public enum Value: Hashable {

        case boolean(Bool)

        case withFilename(String)
    }
}
