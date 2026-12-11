public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    public init(parsing field: some Swift.Sequence<UInt8>) throws(Error) {
        var parser = Parser(Array(field))
        self = try parser.policy()
    }
}
