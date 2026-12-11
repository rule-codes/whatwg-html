public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    // UNFROZEN: an error; cases and details will be added
    public enum Error: Swift.Error, Sendable, Hashable {

        case malformed(at: Int)

        case unknown(String)

        case character(at: Int)
    }
}
