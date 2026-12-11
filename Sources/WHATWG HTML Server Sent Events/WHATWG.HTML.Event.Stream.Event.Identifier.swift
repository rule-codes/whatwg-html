public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream.Event {

    @frozen public struct Identifier: Sendable, Hashable {

        public let rawValue: String

        public init(validating text: String) throws(Error) {
            var offset = 0
            for byte in text.utf8 {
                if byte == 0x0D || byte == 0x0A { throw .lineBreak(at: offset) }
                if byte == 0x00 { throw .null(at: offset) }
                offset += 1
            }
            self.rawValue = text
        }

        init(unchecked text: String) {
            self.rawValue = text
        }
    }
}

extension WHATWG.HTML.Event.Stream.Event.Identifier {

    public static let empty = Self(unchecked: "")
}

extension WHATWG.HTML.Event.Stream.Event.Identifier: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Event.Stream.Event.Identifier: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        do {
            try self.init(validating: value)
        } catch {
            preconditionFailure("An event ID holds no line break and no NULL")
        }
    }
}
