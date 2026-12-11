public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    // UNFROZEN: an error; cases and details will be added
    public enum Error: Swift.Error, Sendable, Hashable {

        case lineBreak(at: Int)

        case null(at: Int)
    }
}
