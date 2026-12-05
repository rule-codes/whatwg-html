import Formatter
public import ISO_8601

extension WHATWG.HTML.DateTime {

    @dynamicMemberLookup public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        /// A global date and time string: the moment in UTC, ending in `Z`.
        public init(dateTime: ISO.`8601`.DateTime) {
            self.rawValue = ISO.`8601`.DateTime.Formatter.format(dateTime)
        }
    }
}

extension WHATWG.HTML.DateTime.Attribute {

    @inlinable public static var attribute: String { "datetime" }
}

extension WHATWG.HTML.DateTime.Attribute {

    /// A date string, `YYYY-MM-DD`.
    public static func date(
        year: some BinaryInteger,
        month: some BinaryInteger,
        day: some BinaryInteger
    ) throws(ISO.`8601`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.DateTime(year: Int(year), month: Int(month), day: Int(day))
        return WHATWG.HTML.DateTime.Attribute(ISO.`8601`.DateTime.Formatter.format(dt, time: .none))
    }

    /// A local date and time string, with no time zone.
    public static func dateTime(
        year: some BinaryInteger,
        month: some BinaryInteger,
        day: some BinaryInteger,
        hour: some BinaryInteger,
        minute: some BinaryInteger,
        second: some BinaryInteger = 0 as Int
    ) throws(ISO.`8601`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.DateTime(
            year: Int(year),
            month: Int(month),
            day: Int(day),
            hour: Int(hour),
            minute: Int(minute),
            second: Int(second)
        )
        return WHATWG.HTML.DateTime.Attribute(ISO.`8601`.DateTime.Formatter.format(dt, timezone: .none))
    }

    /// A global date and time string that keeps the given offset from UTC.
    public static func dateTimeWithOffset(
        year: some BinaryInteger,
        month: some BinaryInteger,
        day: some BinaryInteger,
        hour: some BinaryInteger,
        minute: some BinaryInteger,
        second: some BinaryInteger = 0 as Int,
        offset: ISO.`8601`.Timezone.Offset
    ) throws(ISO.`8601`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.DateTime(
            year: Int(year),
            month: Int(month),
            day: Int(day),
            hour: Int(hour),
            minute: Int(minute),
            second: Int(second),
            offset: offset
        )
        return WHATWG.HTML.DateTime.Attribute(
            ISO.`8601`.DateTime.Formatter.format(dt, timezone: .offset(extended: true))
        )
    }

    /// A global date and time string in UTC, ending in `Z`.
    public static func utc(
        year: some BinaryInteger,
        month: some BinaryInteger,
        day: some BinaryInteger,
        hour: some BinaryInteger,
        minute: some BinaryInteger,
        second: some BinaryInteger = 0 as Int
    ) throws(ISO.`8601`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.DateTime(
            year: Int(year),
            month: Int(month),
            day: Int(day),
            hour: Int(hour),
            minute: Int(minute),
            second: Int(second)
        )
        return WHATWG.HTML.DateTime.Attribute(dateTime: dt)
    }

    public static func yearMonth(year: some BinaryInteger, month: some BinaryInteger) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(
            "\(Int(year).formatted(.decimal.padded(width: Cardinal(UInt(4)))))-\(Int(month).formatted(.decimal.padded(width: Cardinal(UInt(2)))))"
        )
    }

    public static func year(_ year: some BinaryInteger) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(Int(year).formatted(.decimal.padded(width: Cardinal(UInt(4)))))
    }

    public static func time(
        hour: some BinaryInteger,
        minute: some BinaryInteger,
        second: some BinaryInteger = 0 as Int
    ) -> WHATWG.HTML.DateTime.Attribute {
        let h = Int(hour).formatted(.decimal.padded(width: Cardinal(UInt(2))))
        let m = Int(minute).formatted(.decimal.padded(width: Cardinal(UInt(2))))
        guard second > 0 else {
            return WHATWG.HTML.DateTime.Attribute("\(h):\(m)")
        }
        let s = Int(second).formatted(.decimal.padded(width: Cardinal(UInt(2))))
        return WHATWG.HTML.DateTime.Attribute("\(h):\(m):\(s)")
    }

    public static func duration(_ iso8601Duration: String) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(iso8601Duration)
    }
}
