public import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener {

    /// A cross-origin opener policy, as one `Cross-Origin-Opener-Policy` header field states
    /// it (HTML section 7.1.3, "Cross-origin opener policies"): a value and an optional
    /// reporting endpoint.
    ///
    /// The field value is a structured field item (RFC 9651): the value as a token, and the
    /// endpoint as the string parameter `report-to`, as in `same-origin; report-to="coop"`.
    public struct Policy: Sendable, Hashable {

        public var value: Value

        /// The name of the reporting endpoint that gets reports of violations.
        public var reportTo: Endpoint?

        public init(_ value: Value, reportTo: Endpoint? = nil) {
            self.value = value
            self.reportTo = reportTo
        }
    }
}

extension WHATWG.HTML.Opener.Policy {

    /// The name of the header field that enforces the policy.
    public static let field: String = "Cross-Origin-Opener-Policy"

    /// The name of the header field that reports violations of the policy and does not
    /// enforce it. Its value has the same form.
    public static let reportOnlyField: String = "Cross-Origin-Opener-Policy-Report-Only"
}

extension WHATWG.HTML.Opener.Policy: CustomStringConvertible {

    /// The header field value.
    public var description: String {
        String(decoding: bytes, as: UTF8.self)
    }
}
