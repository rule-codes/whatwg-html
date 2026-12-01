public import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener.Policy {

    /// Why bytes are not a cross-origin opener policy. Each offset counts bytes.
    public enum Error: Swift.Error, Sendable, Hashable {

        /// The bytes are not a structured field item whose value is a token, and the first
        /// byte that breaks the grammar is at the offset.
        case malformed(at: Int)

        /// The value is a token that names no policy value.
        case unknown(String)

        /// A byte that a structured field string cannot hold, outside U+0020 to U+007E.
        case character(at: Int)
    }
}
