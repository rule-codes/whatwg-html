extension WHATWG.HTML.Step {

    @dynamicMemberLookup
    @frozen
    public enum Attribute: WHATWG.HTML.StringAttribute, ExpressibleByFloatLiteral,
        ExpressibleByIntegerLiteral
    {

        case value(Double)

        case any

        public init(value: String) {
            self =
                if value.utf8.elementsEqual("any".utf8, by: { $0 | 0x20 == $1 }) {
                    .any
                } else if value.utf8.allSatisfy({ (0x30...0x39).contains($0) || ".eE+-".utf8.contains($0) }),
                    let doubleValue = Double(value),
                    doubleValue.isFinite,
                    doubleValue > 0
                {
                    .value(doubleValue)
                } else {
                    .any
                }
        }

        public init(floatLiteral value: Double) { self = .value(value) }

        public init(integerLiteral value: IntegerLiteralType) { self = .value(Double(value)) }
    }
}

extension WHATWG.HTML.Step.Attribute {
    @inlinable public static var attribute: String { "step" }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .value(let value): return value.description
        case .any: return "any"
        }
    }

    public static let integer: Self = 1

    public static let tenth: Self = 0.1

    public static let hundredth: Self = 0.01

    public static let thousandth: Self = 0.001

    public static let money: Self = 0.01

    public static let weekly: Self = 7
}
