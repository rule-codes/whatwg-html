import ISO_8601_1
import Testing
import WHATWG_HTML

enum `DateTime Tests` {}

extension `DateTime Tests` {
    @Suite struct `DateTime Test` {
        @Test func `DateTime attribute should be datetime`() {
            #expect(WHATWG.HTML.DateTime.Attribute.attribute == "datetime")
        }

        @Test func `a date is a date string`() throws {
            #expect(try WHATWG.HTML.DateTime.Attribute.date(year: 2026, month: 11, day: 29).rawValue == "2026-11-29")
        }

        @Test func `a local date and time has no zone`() throws {
            let attribute = try WHATWG.HTML.DateTime.Attribute.dateTime(year: 2026, month: 11, day: 29, hour: 9, minute: 30)
            #expect(attribute.rawValue == "2026-11-29T09:30:00")
        }

        @Test func `a date and time with an offset keeps the offset`() throws {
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

        @Test func `a UTC date and time ends in Z`() throws {
            let attribute = try WHATWG.HTML.DateTime.Attribute.utc(year: 2026, month: 11, day: 29, hour: 9, minute: 30)
            #expect(attribute.rawValue == "2026-11-29T09:30:00Z")
        }
    }
}
