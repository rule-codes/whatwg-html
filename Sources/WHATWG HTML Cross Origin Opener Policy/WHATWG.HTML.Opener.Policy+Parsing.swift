public import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener.Policy {

    /// The policy a header field value states, read as the standard obtains it: the value as
    /// a structured field item whose bare item is a token, and the `report-to` parameter when
    /// it is a string. Spaces and tabs around the value are skipped, other parameters are
    /// ignored, and of two parameters with the same key the last one counts.
    ///
    /// A value that is not such an item, or a token that names no policy value, is refused.
    /// A browser treats both as `unsafe-none`.
    public init(parsing field: some Swift.Sequence<UInt8>) throws(Error) {
        var parser = Parser(Array(field))
        self = try parser.policy()
    }
}
