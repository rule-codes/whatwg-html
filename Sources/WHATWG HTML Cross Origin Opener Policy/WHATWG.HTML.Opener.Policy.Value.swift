public import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener.Policy {

    /// An opener policy value. The standard's value `same-origin-plus-COEP` comes from
    /// `same-origin` together with an embedder policy, and is not written in this header field.
    public enum Value: String, Sendable, Hashable, CaseIterable {

        /// `unsafe-none`: the document shares its browsing context group with its opener.
        case unsafeNone = "unsafe-none"

        /// `same-origin-allow-popups`: like `same-origin`, but popups the document opens keep
        /// their opener when their own policy is `unsafe-none`.
        case sameOriginAllowPopups = "same-origin-allow-popups"

        /// `same-origin`: the document shares its browsing context group only with same-origin
        /// documents that also use `same-origin`.
        case sameOrigin = "same-origin"

        /// `noopener-allow-popups`: the document always gets a new browsing context group, and
        /// popups it opens keep their opener.
        case noopenerAllowPopups = "noopener-allow-popups"
    }
}

extension WHATWG.HTML.Opener.Policy.Value: CustomStringConvertible {

    /// The value as the header field writes it.
    public var description: String { rawValue }
}
