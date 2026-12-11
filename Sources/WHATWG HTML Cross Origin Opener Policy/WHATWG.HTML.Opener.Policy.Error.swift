public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    @frozen public enum Error: Swift.Error, Sendable, Hashable {

        case malformed(at: Int)

        case unknown(String)

        case character(at: Int)
    }
}
