extension WHATWG.HTML.Style {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Style.Attribute {

    @inlinable public static var attribute: String { "style" }
}

extension WHATWG.HTML.Style.Attribute {

    public init(_ declarations: [String: String]) {
        var formattedDeclarations = ""
        for (key, value) in declarations {
            if !formattedDeclarations.isEmpty {
                formattedDeclarations += "; "
            }
            formattedDeclarations += key
            formattedDeclarations += ": "
            formattedDeclarations += value
        }

        self = .init(formattedDeclarations)
    }

    public init(properties: [String: String]) { self.init(properties) }
}

extension WHATWG.HTML.Style.Attribute: ExpressibleByDictionaryLiteral {
    public init(dictionaryLiteral elements: (String, String)...) {
        var formattedDeclarations = ""
        for (key, value) in elements {
            if !formattedDeclarations.isEmpty {
                formattedDeclarations += "; "
            }
            formattedDeclarations += key
            formattedDeclarations += ": "
            formattedDeclarations += value
        }
        self = .init(formattedDeclarations)
    }
}
