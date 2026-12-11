public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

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

    public init(_ policy: WHATWG.HTML.Opener.Policy) {
        self = policy.bytes
    }
}
