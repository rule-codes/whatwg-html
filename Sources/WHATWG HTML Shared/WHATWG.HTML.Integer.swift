extension WHATWG.HTML {

    /// The HTML standard's microsyntax for integers.
    public enum Integer {}
}

extension WHATWG.HTML.Integer {

    /// The rules for parsing non-negative integers: leading ASCII whitespace is skipped,
    /// a `+` or `-` sign is read, then the digits up to the first other character.
    ///
    /// Returns `nil` when there are no digits or the number is below zero. A value above
    /// `limit` is returned as `limit + 1`, so a caller can clamp it without overflow.
    package static func nonNegative(_ text: String, limit: Int) -> Int? {
        var bytes = Substring(text).utf8.drop {
            $0 == 0x20 || $0 == 0x09 || $0 == 0x0A || $0 == 0x0C || $0 == 0x0D
        }
        let negative = bytes.first == 0x2D
        if negative || bytes.first == 0x2B {
            bytes = bytes.dropFirst()
        }
        let digits = bytes.prefix { (0x30...0x39).contains($0) }
        guard !digits.isEmpty else { return nil }
        let value = digits.reduce(0) { Swift.min($0 * 10 + Int($1 &- 0x30), limit + 1) }
        guard !negative || value == 0 else { return nil }
        return value
    }
}
