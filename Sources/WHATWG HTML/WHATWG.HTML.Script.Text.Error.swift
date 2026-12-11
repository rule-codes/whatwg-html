extension WHATWG.HTML.Script.Text {

    @frozen public enum Error: Swift.Error, Sendable, Hashable {

        case end(at: Int)

        case opening(at: Int)

        case unclosed(at: Int)
    }
}
