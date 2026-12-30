extension WHATWG.HTML.Tabindex {

    @frozen public struct Attribute: WHATWG.HTML.Attribute {

        public var value: Int

        public init(_ value: some BinaryInteger) { self.value = Int(clamping: value) }
    }
}

extension WHATWG.HTML.Tabindex.Attribute {

    @inlinable public static var attribute: String { "tabindex" }
}

extension WHATWG.HTML.Tabindex.Attribute {

    public static let notTabbable = WHATWG.HTML.Tabindex.Attribute(-1)

    public static let inDocumentOrder = WHATWG.HTML.Tabindex.Attribute(0)
}

extension WHATWG.HTML.Tabindex.Attribute: CustomStringConvertible {

    public var description: String { return String(self.value) }
}

extension WHATWG.HTML.Tabindex.Attribute {

    public var serialized: String? { String(self.value) }
}
