public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    @frozen public struct Name: Sendable, Hashable {

        public let rawValue: String

        public init(validating text: String) throws(Error) {
            var offset = 0
            for byte in text.utf8 {
                if byte == 0x0D || byte == 0x0A { throw .lineBreak(at: offset) }
                offset += 1
            }
            self.rawValue = text
        }

        init(unchecked text: String) {
            self.rawValue = text
        }
    }
}

extension WHATWG.HTML.Event.Stream.Event.Name {

    public static let message = Self(unchecked: "message")
}

extension WHATWG.HTML.Event.Stream.Event.Name: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Event.Stream.Event.Name: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        do {
            try self.init(validating: value)
        } catch {
            preconditionFailure("An event name holds no line break")
        }
    }
}
