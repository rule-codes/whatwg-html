public import WHATWG_HTML_Shared

extension WHATWG.HTML.Script {

    /// What a `script` element holds, as its `type` attribute decides (HTML section 4.12.1).
    public enum Kind: Sendable, Hashable {

        /// A classic script: no `type`, an empty one, or a JavaScript MIME type essence match.
        case classic

        /// A JavaScript module script: `type="module"`.
        case module

        /// An import map: `type="importmap"`, whose text is JSON.
        case importmap

        /// Speculation rules: `type="speculationrules"`, whose text is JSON.
        case speculationrules

        /// A data block: any other type, such as `application/ld+json`. The user agent does
        /// not run it; its text is data for the page.
        case data
    }
}

extension WHATWG.HTML.Script.Kind {

    /// The JavaScript MIME type essence strings.
    public static let javaScriptEssences: Set<String> = [
        "application/ecmascript", "application/javascript", "application/x-ecmascript",
        "application/x-javascript", "text/ecmascript", "text/javascript", "text/javascript1.0",
        "text/javascript1.1", "text/javascript1.2", "text/javascript1.3", "text/javascript1.4",
        "text/javascript1.5", "text/jscript", "text/livescript", "text/x-ecmascript",
        "text/x-javascript",
    ]

    /// The kind a `type` attribute value gives, by the standard's processing model: the
    /// empty value is JavaScript; any other value is stripped of leading and trailing ASCII
    /// whitespace and compared without regard to ASCII case.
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

    /// What a `script` element with this `type` holds.
    public var kind: WHATWG.HTML.Script.Kind { .init(type: rawValue) }
}
