import ISO_8601_1
import Testing
import WHATWG_HTML

enum `DateTime Tests` {}

extension `DateTime Tests` {
    @Suite struct `DateTime Test` {
        @Test(.tags(.`section dates`)) func `DateTime attribute should be datetime`() {
            #expect(WHATWG.HTML.DateTime.Attribute.attribute == "datetime")
        }

        @Test(.tags(.`section dates`)) func `a date is a date string`() throws {
            #expect(try WHATWG.HTML.DateTime.Attribute.date(year: 2026, month: 11, day: 29).rawValue == "2026-11-29")
        }

        @Test(.tags(.`section dates`)) func `a local date and time has no zone`() throws {
            let attribute = try WHATWG.HTML.DateTime.Attribute.dateTime(year: 2026, month: 11, day: 29, hour: 9, minute: 30)
            #expect(attribute.rawValue == "2026-11-29T09:30:00")
        }

        @Test(.tags(.`section dates`)) func `a date and time with an offset keeps the offset`() throws {
            let attribute = try WHATWG.HTML.DateTime.Attribute.dateTimeWithOffset(
                year: 2026,
                month: 11,
                day: 29,
                hour: 9,
                minute: 30,
                offset: try ISO.`8601`.`1`.Timezone.Offset(seconds: 7_200)
            )
            #expect(attribute.rawValue == "2026-11-29T09:30:00+02:00")
        }

        @Test(.tags(.`section dates`)) func `a part that no date has is refused`() {
            #expect(throws: ISO.`8601`.`1`.DateTime.Error.self) {
                try WHATWG.HTML.DateTime.Attribute.date(year: 2026, month: Int.max, day: 1)
            }
            #expect(throws: ISO.`8601`.`1`.DateTime.Error.hourOutOfRange(Int.min)) {
                try WHATWG.HTML.DateTime.Attribute.utc(year: 2026, month: 1, day: 1, hour: Int.min, minute: 0)
            }
        }

        @Test(.tags(.`section dates`)) func `the largest number is written whole`() {
            #expect(WHATWG.HTML.DateTime.Attribute.year(Int.max).rawValue == "\(Int.max)")
        }

        @Test(.tags(.`section dates`)) func `a UTC date and time ends in Z`() throws {
            let attribute = try WHATWG.HTML.DateTime.Attribute.utc(year: 2026, month: 11, day: 29, hour: 9, minute: 30)
            #expect(attribute.rawValue == "2026-11-29T09:30:00Z")
        }
    }
}
