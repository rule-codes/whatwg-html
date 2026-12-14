import ASCII

extension WHATWG.HTML {

    public protocol BooleanAttribute: WHATWG.HTML.Attribute, CustomStringConvertible,
        ExpressibleByBooleanLiteral, CaseIterable, RawRepresentable
    {
        var rawValue: Bool { get }
        init(rawValue: Bool)
    }
}

extension WHATWG.HTML.BooleanAttribute {
    // swift-linter:disable:next bool public parameter
    // REASON: the witness of ExpressibleByBooleanLiteral.init(booleanLiteral:), which BooleanAttribute refines; Swift fixes its Bool parameter.
    public init(booleanLiteral value: Bool) { self.init(rawValue: value) }
}

extension WHATWG.HTML.BooleanAttribute {

    public var description: String { rawValue ? "true" : "false" }
}

extension WHATWG.HTML.BooleanAttribute {

    public var serialized: String? { rawValue ? "" : nil }
}

extension WHATWG.HTML.BooleanAttribute {
    @inlinable public static var allCases: [Self] { [true, false] }
}

extension WHATWG.HTML.BooleanAttribute {
    public subscript<T>(dynamicMember keyPath: KeyPath<Bool, T>) -> T {
        self.rawValue[keyPath: keyPath]
    }
}
