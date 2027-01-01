import Testing
import WHATWG_HTML
import WHATWG_HTML_Cross_Origin_Opener_Policy

@Suite struct `Policy Tests` {

    typealias Policy = WHATWG.HTML.Opener.Policy

    func parse(_ text: String) throws(Policy.Error) -> Policy {
        try Policy(parsing: text.utf8)
    }

    @Test(.tags(.`section the-coop-headers`)) func `The header field names`() {
        #expect(Policy.field == "Cross-Origin-Opener-Policy")
        #expect(Policy.reportOnlyField == "Cross-Origin-Opener-Policy-Report-Only")
    }

    @Test(.tags(.`section the-coop-headers`), arguments: Policy.Value.allCases)
    func `Each value round trips`(value: Policy.Value) throws {
        let policy = Policy(value)
        #expect(policy.description == value.rawValue)
        #expect(try Policy(parsing: [UInt8](policy)) == policy)
    }

    @Test(.tags(.`section the-coop-headers`), arguments: Policy.Value.allCases)
    func `Each value with report-to round trips`(value: Policy.Value) throws {
        let policy = Policy(value, reportTo: "coop")
        #expect(policy.description == "\(value.rawValue); report-to=\"coop\"")
        #expect(try Policy(parsing: [UInt8](policy)) == policy)
    }

    @Test(.tags(.`section cross-origin-opener-policies`)) func `The four values are spelled as the standard spells them`() {
        #expect(
            Policy.Value.allCases.map(\.rawValue) == [
                "unsafe-none", "same-origin-allow-popups", "same-origin", "noopener-allow-popups",
            ]
        )
    }

    @Test func `An endpoint with a quote and a backslash is escaped and round trips`() throws {
        let policy = Policy(.sameOrigin, reportTo: "a\"b\\c")
        #expect(policy.description == #"same-origin; report-to="a\"b\\c""#)
        #expect(try Policy(parsing: [UInt8](policy)) == policy)
    }

    @Test(.tags(.`section the-coop-headers`)) func `An unknown value is refused`() {
        #expect(throws: Policy.Error.unknown("same-site")) { try parse("same-site") }
        #expect(throws: Policy.Error.unknown("Same-Origin")) { try parse("Same-Origin") }
        #expect(throws: Policy.Error.unknown("same-origin-plus-COEP")) { try parse("same-origin-plus-COEP") }
    }

    @Test(.tags(.`section the-coop-headers`)) func `A value that is not a token is refused`() {
        #expect(throws: Policy.Error.malformed(at: 0)) { try parse("\"same-origin\"") }
        #expect(throws: Policy.Error.malformed(at: 0)) { try parse("") }
    }

    @Test func `Two values in one field are refused`() {
        #expect(throws: Policy.Error.malformed(at: 11)) { try parse("same-origin, unsafe-none") }
    }

    @Test func `Spaces and tabs around the value are skipped`() throws {
        #expect(try parse(" \tsame-origin \t") == Policy(.sameOrigin))
    }

    @Test(.tags(.`section the-coop-headers`)) func `Other parameters are ignored and the last report-to counts`() throws {
        #expect(try parse("same-origin; foo=1; report-to=\"a\";bar;  report-to=\"b\"") == Policy(.sameOrigin, reportTo: "b"))
    }

    @Test(.tags(.`section the-coop-headers`)) func `A report-to that is not a string is ignored`() throws {
        #expect(try parse("same-origin; report-to=coop") == Policy(.sameOrigin))
        #expect(try parse("same-origin; report-to=\"a\"; report-to=?1") == Policy(.sameOrigin))
    }

    @Test func `A malformed parameter is refused`() {
        #expect(throws: Policy.Error.malformed(at: 13)) { try parse("same-origin; Report-To=\"a\"") }
        #expect(throws: Policy.Error.malformed(at: 25)) { try parse("same-origin; report-to=\"a") }
        #expect(throws: Policy.Error.malformed(at: 22)) { try parse("same-origin; report-to =\"a\"") }
    }

    @Test(arguments: [
        ("same-origin; a=-", 16), ("same-origin; a=1234567890123456", 31), ("same-origin; a=1234567890123.1", 28),
        ("same-origin; a=1.", 17), ("same-origin; a=1.2345", 21), ("same-origin; a=?2", 16), ("same-origin; a=?", 16),
        ("same-origin; a=:A", 17), ("same-origin; a=:A!:", 17), ("same-origin; a=\"\\", 17),
        ("same-origin; a=\"\\x\"", 17), ("same-origin; a=\"\u{7F}\"", 16), ("same-origin; a=", 15),
        ("same-origin; a=!", 15), ("same-origin;", 12), (" \t ", 3),
    ])
    func `A malformed item is refused where it breaks`(text: String, offset: Int) {
        #expect(throws: Policy.Error.malformed(at: offset)) { try parse(text) }
    }

    @Test(arguments: ["-1", "123456789012345", "123456789012.123", "?0", "::", "\"\\\"\\\\\"", "\"\""])
    func `An item at its limit is read`(item: String) throws {
        #expect(try parse("same-origin;a=" + item) == Policy(.sameOrigin))
    }

    @Test func `A key starts with a lowercase letter or an asterisk`() throws {
        #expect(try parse("same-origin;*a=1;b=2") == Policy(.sameOrigin))
        #expect(throws: Policy.Error.malformed(at: 12)) { try parse("same-origin;1=1") }
    }

    @Test func `A literal endpoint outside printable ASCII stops the program`() async {
        await #expect(processExitsWith: .failure) { _ = Policy.Endpoint(stringLiteral: "\u{7F}") }
    }

    @Test func `An endpoint outside printable ASCII is refused`() {
        #expect(throws: Policy.Error.character(at: 1)) { try Policy.Endpoint(validating: "aé") }
        #expect(throws: Policy.Error.character(at: 0)) { try Policy.Endpoint(validating: "\n") }
    }
}

extension `Policy Tests` {
    @Test(arguments: ["same-origin; a=:aZ09+/=:", "same-origin; a=*t:/", "same-origin; a=:AAAA:"])
    func `parameters of every item type are skipped`(text: String) throws {
        let policy = try WHATWG.HTML.Opener.Policy(parsing: text.utf8)
        #expect(policy.description == "same-origin")
    }
}
