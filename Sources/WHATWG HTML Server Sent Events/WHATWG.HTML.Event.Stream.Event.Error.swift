public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    @frozen public enum Error: Swift.Error, Sendable, Hashable {

        case lineBreak(at: Int)

        case null(at: Int)
    }
}
