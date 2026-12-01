public import WHATWG_HTML_Shared

extension WHATWG.HTML.Opener.Policy {

    /// The header field value in ASCII: the value, then `; report-to=` and the endpoint as a
    /// quoted string with `"` and `\` escaped.
    public var bytes: [UInt8] {
        var result = Array(value.description.utf8)
        if let reportTo {
            result.append(contentsOf: "; report-to=\"".utf8)
            for byte in reportTo.description.utf8 {
                if byte == 0x22 || byte == 0x5C { result.append(0x5C) }
                result.append(byte)
            }
            result.append(0x22)
        }
        return result
    }
}

extension [UInt8] {

    /// The policy written as a header field value.
    public init(_ policy: WHATWG.HTML.Opener.Policy) {
        self = policy.bytes
    }
}
