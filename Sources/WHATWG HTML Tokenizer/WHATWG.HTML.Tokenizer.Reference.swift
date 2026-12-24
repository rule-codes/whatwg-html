public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    public enum Reference {}
}

extension WHATWG.HTML.Tokenizer.Reference {

    public static func characters(named name: some Swift.StringProtocol) -> String? {
        let bytes = Array(name.utf8)
        return index(of: ArraySlice(bytes)).map { replacements[$0] }
    }

    public static func character(numbered code: UInt32) -> Unicode.Scalar {
        let remapped = 0x80...0x9F ~= code ? windows1252[Int(code - 0x80)] ?? code : code
        guard remapped != 0, let scalar = Unicode.Scalar(remapped) else { return "\u{FFFD}" }
        return scalar
    }

    static let windows1252: [UInt32?] = [
        0x20AC, nil, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
        0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, nil, 0x017D, nil,
        nil, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
        0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, nil, 0x017E, 0x0178,
    ]

    static func index(of name: ArraySlice<UInt8>) -> Int? {
        var low = 0
        var high = names.count
        while low < high {
            let middle = (low + high) / 2
            let candidate = names[middle].utf8
            if candidate.elementsEqual(name) {
                return middle
            }
            if candidate.lexicographicallyPrecedes(name) {
                low = middle + 1
            } else {
                high = middle
            }
        }
        return nil
    }

    static func longestMatch(in bytes: ArraySlice<UInt8>) -> (length: Int, characters: String)? {
        let longest = 32
        let run = bytes.prefix(longest).prefix { WHATWG.HTML.Tokenizer.isAlphanumeric($0) }
        let afterRun = run.endIndex
        if afterRun < bytes.endIndex, bytes[afterRun] == UInt8(ascii: ";"),
            let found = index(of: bytes[bytes.startIndex...afterRun])
        {
            return (run.count + 1, replacements[found])
        }
        for length in stride(from: run.count, to: 0, by: -1) {
            if let found = index(of: run.prefix(length)) {
                return (length, replacements[found])
            }
        }
        return nil
    }
}
