public import Cardinal

extension String {
    public static func format(year: some BinaryInteger, month: some BinaryInteger, day: some BinaryInteger) -> String {
        return
            "\(String(year).padded(to: 4, with: "0"))-\(String(month).padded(to: 2, with: "0"))-\(String(day).padded(to: 2, with: "0"))"
    }

    public static func format(year: some BinaryInteger, month: some BinaryInteger) -> String {
        return "\(String(year).padded(to: 4, with: "0"))-\(String(month).padded(to: 2, with: "0"))"
    }

    public static func format(year: some BinaryInteger, week: some BinaryInteger) -> String {
        return "\(String(year).padded(to: 4, with: "0"))-W\(String(week).padded(to: 2, with: "0"))"
    }

    public static func format(hour: some BinaryInteger, minute: some BinaryInteger) -> String {
        return "\(String(hour).padded(to: 2, with: "0")):\(String(minute).padded(to: 2, with: "0"))"
    }

    public static func format(year: some BinaryInteger, month: some BinaryInteger, day: some BinaryInteger, hour: some BinaryInteger, minute: some BinaryInteger) -> String {
        return
            "\(String(year).padded(to: 4, with: "0"))-\(String(month).padded(to: 2, with: "0"))-\(String(day).padded(to: 2, with: "0"))T\(String(hour).padded(to: 2, with: "0")):\(String(minute).padded(to: 2, with: "0"))"
    }

    public func padded(to width: Cardinal, with character: Character) -> String {
        let padding = max(0, Int(clamping: width.rawValue) - self.count)
        return String(repeating: character, count: padding) + self
    }

    @_disfavoredOverload
    @available(*, deprecated, message: "rewrite: padded(to: Cardinal(UInt(clamping: $0)), with: $1)")
    public func padded(to width: some BinaryInteger, with character: Character) -> String {
        padded(to: Cardinal(UInt(clamping: width)), with: character)
    }
}
