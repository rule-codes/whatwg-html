public import WHATWG_HTML

extension WHATWG.HTML.Opener {

    // UNFROZEN: a record of attributes; more attributes will join
    public struct Policy: Sendable, Hashable {

        public var value: Value

        public var reportTo: Endpoint?

        public init(_ value: Value, reportTo: Endpoint? = nil) {
            self.value = value
            self.reportTo = reportTo
        }
    }
}

extension WHATWG.HTML.Opener.Policy {

    public static let field: String = "Cross-Origin-Opener-Policy"

    public static let reportOnlyField: String = "Cross-Origin-Opener-Policy-Report-Only"
}

extension WHATWG.HTML.Opener.Policy: CustomStringConvertible {

    public var description: String {
        String(decoding: bytes, as: UTF8.self)
    }
}
