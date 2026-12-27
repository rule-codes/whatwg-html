import Formatter
public import ISO_8601_1

extension WHATWG.HTML.DateTime {

    @dynamicMemberLookup @frozen public struct Attribute: WHATWG.HTML.StringAttribute {

        public let rawValue: String

        public init(value: String) { self.rawValue = value }

        public init(dateTime: ISO.`8601`.`1`.DateTime) {
            self.rawValue = ISO.`8601`.`1`.DateTime.Formatter.format(dateTime)
        }
    }
}

extension WHATWG.HTML.DateTime.Attribute {

    @inlinable public static var attribute: String { "datetime" }
}

extension WHATWG.HTML.DateTime.Attribute {

    public static func date(
        year: Int,
        month: Int,
        day: Int
    ) throws(ISO.`8601`.`1`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.`1`.DateTime(year: year, month: month, day: day)
        return WHATWG.HTML.DateTime.Attribute(ISO.`8601`.`1`.DateTime.Formatter.format(dt, time: .none))
    }

    public static func dateTime(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int,
        second: Int = 0
    ) throws(ISO.`8601`.`1`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.`1`.DateTime(
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute,
            second: second
        )
        return WHATWG.HTML.DateTime.Attribute(ISO.`8601`.`1`.DateTime.Formatter.format(dt, timezone: .none))
    }

    public static func dateTimeWithOffset(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int,
        second: Int = 0,
        offset: ISO.`8601`.`1`.Timezone.Offset
    ) throws(ISO.`8601`.`1`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.`1`.DateTime(
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute,
            second: second,
            offset: offset
        )
        return WHATWG.HTML.DateTime.Attribute(
            ISO.`8601`.`1`.DateTime.Formatter.format(dt, timezone: .offset(extended: true))
        )
    }

    public static func utc(
        year: Int,
        month: Int,
        day: Int,
        hour: Int,
        minute: Int,
        second: Int = 0
    ) throws(ISO.`8601`.`1`.DateTime.Error) -> WHATWG.HTML.DateTime.Attribute {
        let dt = try ISO.`8601`.`1`.DateTime(
            year: year,
            month: month,
            day: day,
            hour: hour,
            minute: minute,
            second: second
        )
        return WHATWG.HTML.DateTime.Attribute(dateTime: dt)
    }

    public static func yearMonth(year: Int, month: Int) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(
            "\(year.formatted(.decimal.padded(width: Cardinal(UInt(4)))))-\(month.formatted(.decimal.padded(width: Cardinal(UInt(2)))))"
        )
    }

    public static func year(_ year: Int) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(year.formatted(.decimal.padded(width: Cardinal(UInt(4)))))
    }

    public static func time(
        hour: Int,
        minute: Int,
        second: Int = 0
    ) -> WHATWG.HTML.DateTime.Attribute {
        let h = hour.formatted(.decimal.padded(width: Cardinal(UInt(2))))
        let m = minute.formatted(.decimal.padded(width: Cardinal(UInt(2))))
        guard second > 0 else {
            return WHATWG.HTML.DateTime.Attribute("\(h):\(m)")
        }
        let s = second.formatted(.decimal.padded(width: Cardinal(UInt(2))))
        return WHATWG.HTML.DateTime.Attribute("\(h):\(m):\(s)")
    }

    public static func duration(_ iso8601Duration: String) -> WHATWG.HTML.DateTime.Attribute {
        WHATWG.HTML.DateTime.Attribute(iso8601Duration)
    }
}
