extension WHATWG.HTML.Font.Size {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }
    }
}

extension WHATWG.HTML.Font.Size.Attribute {

    @inlinable public static var attribute: String { "size" }

    public static let range: ClosedRange<Int> = 1...7

    private static let steps: ClosedRange<Int> = -2...4
}

extension WHATWG.HTML.Font.Size.Attribute: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: Int) {
        precondition(Self.range.contains(value), "A font size is from 1 to 7")
        self.rawValue = String(value)
    }
}

extension WHATWG.HTML.Font.Size.Attribute {

    public init?(numericValue: some BinaryInteger) {
        guard let size = Int(exactly: numericValue), Self.range.contains(size) else { return nil }
        self.rawValue = String(size)
    }

    public init?(relativeValue: some BinaryInteger) {
        guard let step = Int(exactly: relativeValue), Self.steps.contains(step) else { return nil }
        self.rawValue = step < 0 ? "\(step)" : "+\(step)"
    }

    public var size: Int? {
        var bytes = Substring(rawValue).utf8.drop {
            $0 == 0x20 || $0 == 0x09 || $0 == 0x0A || $0 == 0x0C || $0 == 0x0D
        }
        let sign = bytes.first
        if sign == 0x2B || sign == 0x2D { bytes = bytes.dropFirst() }
        let digits = bytes.prefix { (0x30...0x39).contains($0) }
        guard !digits.isEmpty else { return nil }
        let value = Int(UInt8(Substring(digits)) ?? .max)
        let size = sign == 0x2B ? value + 3 : sign == 0x2D ? 3 - value : value
        return Swift.min(Swift.max(size, Self.range.lowerBound), Self.range.upperBound)
    }
}
