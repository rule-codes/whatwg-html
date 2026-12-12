extension WHATWG.HTML.Script {

    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Kind: Sendable, Hashable {

        case classic

        case module

        case importmap

        case speculationrules

        case data
    }
}

extension WHATWG.HTML.Script.Kind {

    public static let javaScriptEssences: Set<String> = [
        "application/ecmascript", "application/javascript", "application/x-ecmascript",
        "application/x-javascript", "text/ecmascript", "text/javascript", "text/javascript1.0",
        "text/javascript1.1", "text/javascript1.2", "text/javascript1.3", "text/javascript1.4",
        "text/javascript1.5", "text/jscript", "text/livescript", "text/x-ecmascript",
        "text/x-javascript",
    ]

    public init(type: String) {
        guard !type.isEmpty else {
            self = .classic
            return
        }
        var bytes = Substring(type).utf8.drop(while: Self.isWhitespace)
        while let last = bytes.last, Self.isWhitespace(last) { bytes = bytes.dropLast() }
        var lowered = ""
        lowered.reserveCapacity(bytes.count)
        for byte in bytes {
            lowered.unicodeScalars.append(Unicode.Scalar((0x41...0x5A).contains(byte) ? byte | 0x20 : byte))
        }
        self =
            switch lowered {
            case "module": .module
            case "importmap": .importmap
            case "speculationrules": .speculationrules
            case _ where Self.javaScriptEssences.contains(lowered): .classic
            default: .data
            }
    }

    private static func isWhitespace(_ byte: UInt8) -> Bool {
        byte == 0x20 || byte == 0x09 || byte == 0x0A || byte == 0x0C || byte == 0x0D
    }
}

extension WHATWG.HTML.Script.`Type`.Attribute {

    public var kind: WHATWG.HTML.Script.Kind { .init(type: rawValue) }
}
