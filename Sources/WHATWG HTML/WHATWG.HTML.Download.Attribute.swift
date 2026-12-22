extension WHATWG.HTML.Download {

    @frozen public struct Attribute: WHATWG.HTML.Attribute, CustomStringConvertible {

        public var value: Value

        public init() { self.value = .boolean(true) }

        public init(_ include: Bool) { self.value = .boolean(include) }

        public init(_ filename: String) { self.value = .withFilename(filename) }
    }
}

extension WHATWG.HTML.Download.Attribute {

    @inlinable public static var attribute: String { "download" }

    public var description: String {
        switch value {
        case .boolean: return ""
        case .withFilename(let filename): return filename
        }
    }

    public var shouldInclude: Bool {
        switch value {
        case .boolean(let include): return include
        case .withFilename: return true
        }
    }
}

extension WHATWG.HTML.Download.Attribute: ExpressibleByBooleanLiteral {

    public init(booleanLiteral value: BooleanLiteralType) { self.init(value) }
}

extension WHATWG.HTML.Download.Attribute: ExpressibleByStringLiteral {

    public init(stringLiteral value: String) { self.init(value) }
}

extension WHATWG.HTML.Download.Attribute {

    public var serialized: String? {
        switch value {
        case .boolean(let include): include ? "" : nil
        case .withFilename(let filename): filename
        }
    }
}
