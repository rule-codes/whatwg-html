extension WHATWG.HTML.Script.Text {

    // UNFROZEN: an error; cases and details will be added
    public enum Error: Swift.Error, Sendable, Hashable {

        case end(at: Int)

        case opening(at: Int)

        case unclosed(at: Int)
    }
}
