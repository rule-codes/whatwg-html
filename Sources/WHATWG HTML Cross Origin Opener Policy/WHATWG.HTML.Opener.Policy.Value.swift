public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Value: String, Sendable, Hashable, CaseIterable {

        case unsafeNone = "unsafe-none"

        case sameOriginAllowPopups = "same-origin-allow-popups"

        case sameOrigin = "same-origin"

        case noopenerAllowPopups = "noopener-allow-popups"
    }
}

extension WHATWG.HTML.Opener.Policy.Value: CustomStringConvertible {

    public var description: String { rawValue }
}
