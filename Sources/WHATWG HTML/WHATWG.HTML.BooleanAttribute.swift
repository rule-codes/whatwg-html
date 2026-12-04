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
    @available(*, deprecated, renamed: "init(rawValue:)")
    public init(value: Bool) { self.init(rawValue: value) }
}

extension WHATWG.HTML.BooleanAttribute {
    public init(booleanLiteral value: Bool) { self.init(rawValue: value) }
}

extension WHATWG.HTML.BooleanAttribute {

    public var description: String { rawValue ? "true" : "false" }
}

extension WHATWG.HTML.BooleanAttribute {
    @inlinable public static var allCases: [Self] { [true, false] }
}

extension WHATWG.HTML.BooleanAttribute {
    public subscript<T>(dynamicMember keyPath: KeyPath<Bool, T>) -> T {
        self.rawValue[keyPath: keyPath]
    }
}
