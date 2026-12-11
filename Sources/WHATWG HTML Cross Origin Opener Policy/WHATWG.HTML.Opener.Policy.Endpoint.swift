public import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    @frozen public struct Endpoint: Sendable, Hashable {

        public let rawValue: String

        public init(validating name: String) throws(Error) {
            var offset = 0
            for byte in name.utf8 {
                guard (0x20...0x7E).contains(byte) else { throw .character(at: offset) }
                offset += 1
            }
            self.rawValue = name
        }

        init(unchecked name: String) {
            self.rawValue = name
        }
    }
}

extension WHATWG.HTML.Opener.Policy.Endpoint: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Opener.Policy.Endpoint: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        do {
            try self.init(validating: value)
        } catch {
            preconditionFailure("An endpoint name holds only the characters U+0020 to U+007E")
        }
    }
}
