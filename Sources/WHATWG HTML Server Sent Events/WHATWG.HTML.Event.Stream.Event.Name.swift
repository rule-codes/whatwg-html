public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event.Stream.Event {

    /// The value of an `event` field: any text with no carriage return or line feed.
    public struct Name: Sendable, Hashable {

        public let rawValue: String

        /// The text, when it holds no line break.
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

    /// The type a client gives an event with no `event` field.
    public static let message = Self(unchecked: "message")
}

extension WHATWG.HTML.Event.Stream.Event.Name: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Event.Stream.Event.Name: ExpressibleByStringLiteral {

    /// A name written in the source. It must hold no line break.
    public init(stringLiteral value: String) {
        do {
            try self.init(validating: value)
        } catch {
            preconditionFailure("An event name holds no line break")
        }
    }
}
