extension WHATWG.HTML.Class {

    @frozen public struct Name: RawRepresentable, Hashable, Sendable {

        public let rawValue: String

        public init?(rawValue: String) {
            guard Self.isToken(rawValue) else { return nil }
            self.rawValue = rawValue
        }
    }
}

extension WHATWG.HTML.Class.Name: CustomStringConvertible {

    public var description: String { rawValue }
}

extension WHATWG.HTML.Class.Name {

    static func isToken(_ text: String) -> Bool {
        !text.isEmpty && !text.utf8.contains(where: isWhitespace)
    }

    static func isWhitespace(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x0D
    }
}

extension WHATWG.HTML.Class.Name: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) {
        precondition(Self.isToken(value), "A class name is not empty and holds no ASCII whitespace")
        self.rawValue = value
    }
}

extension WHATWG.HTML.Class.Attribute {

    public init(_ names: [WHATWG.HTML.Class.Name]) {
        var value = ""
        for name in names {
            if !value.isEmpty {
                value.append(" ")
            }
            value += name.description
        }
        self.init(value: value)
    }

    public var names: [WHATWG.HTML.Class.Name] {
        var names: [WHATWG.HTML.Class.Name] = []
        var bytes = Substring(rawValue).utf8
        while true {
            bytes = bytes.drop(while: WHATWG.HTML.Class.Name.isWhitespace)
            guard !bytes.isEmpty else { return names }
            let end = bytes.firstIndex(where: WHATWG.HTML.Class.Name.isWhitespace) ?? bytes.endIndex
            if let name = WHATWG.HTML.Class.Name(rawValue: String(Substring(bytes[..<end]))) {
                names.append(name)
            }
            bytes = bytes[end...]
        }
    }
}
