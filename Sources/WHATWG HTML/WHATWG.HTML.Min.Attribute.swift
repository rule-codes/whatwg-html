public import ISO_8601_1

extension WHATWG.HTML.Min {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        public init(dateTime: ISO.`8601`.`1`.DateTime) {
            self.rawValue = ISO.`8601`.`1`.DateTime.Formatter.format(dateTime)
        }
    }
}

extension WHATWG.HTML.Min.Attribute {

    @inlinable public static var attribute: String { "min" }
}

extension WHATWG.HTML.Min.Attribute {

    public static let zero = WHATWG.HTML.Min.Attribute(0)
}

extension WHATWG.HTML.Min.Attribute: ExpressibleByIntegerLiteral {
    public init(integerLiteral value: IntegerLiteralType) { self.rawValue = String(value) }
}

extension WHATWG.HTML.Min.Attribute: ExpressibleByFloatLiteral {
    public init(floatLiteral value: FloatLiteralType) { self.rawValue = String(value) }
}

extension WHATWG.HTML.Min.Attribute {

    public static func date(_ year: some BinaryInteger, month: some BinaryInteger, day: some BinaryInteger) -> WHATWG.HTML.Min.Attribute {
        return WHATWG.HTML.Min.Attribute(String.format(year: year, month: month, day: day))
    }

    public static func month(_ year: some BinaryInteger, month: some BinaryInteger) -> WHATWG.HTML.Min.Attribute {
        return WHATWG.HTML.Min.Attribute(String.format(year: year, month: month))
    }

    public static func week(_ year: some BinaryInteger, week: some BinaryInteger) -> WHATWG.HTML.Min.Attribute {
        return WHATWG.HTML.Min.Attribute(String.format(year: year, week: week))
    }

    public static func time(_ hour: some BinaryInteger, minute: some BinaryInteger) -> WHATWG.HTML.Min.Attribute {
        return WHATWG.HTML.Min.Attribute(String.format(hour: hour, minute: minute))
    }

    public static func dateTimeLocal(
        _ year: some BinaryInteger,
        month: some BinaryInteger,
        day: some BinaryInteger,
        hour: some BinaryInteger,
        minute: some BinaryInteger
    ) -> WHATWG.HTML.Min.Attribute {
        return WHATWG.HTML.Min.Attribute(
            String.format(year: year, month: month, day: day, hour: hour, minute: minute)
        )
    }
}
