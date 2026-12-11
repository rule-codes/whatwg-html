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
        let whitespace: Set<UInt8> = [0x20, 0x09, 0x0A, 0x0C, 0x0D]
        var bytes = Substring(type).utf8.drop { whitespace.contains($0) }
        while let last = bytes.last, whitespace.contains(last) { bytes = bytes.dropLast() }
        let lowered = String(
            decoding: bytes.map { (0x41...0x5A).contains($0) ? $0 | 0x20 : $0 },
            as: UTF8.self
        )
        self =
            switch lowered {
            case "module": .module
            case "importmap": .importmap
            case "speculationrules": .speculationrules
            case _ where Self.javaScriptEssences.contains(lowered): .classic
            default: .data
            }
    }
}

extension WHATWG.HTML.Script.`Type`.Attribute {

    public var kind: WHATWG.HTML.Script.Kind { .init(type: rawValue) }
}
