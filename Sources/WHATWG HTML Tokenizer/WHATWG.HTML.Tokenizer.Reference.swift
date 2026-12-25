public import WHATWG_HTML
import WHATWG_HTML_Named_Character_References

extension WHATWG.HTML.Tokenizer {

    public enum Reference {}
}

extension WHATWG.HTML.Tokenizer.Reference {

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

    static func longestMatch(in bytes: ArraySlice<UInt8>) -> (length: Int, characters: String)? {
        let limit = min(bytes.startIndex + 32, bytes.endIndex)
        var afterRun = bytes.startIndex
        while afterRun < limit, WHATWG.HTML.Tokenizer.isAlphanumeric(bytes[afterRun]) { afterRun += 1 }
        let run = bytes[bytes.startIndex..<afterRun]
        if afterRun < bytes.endIndex, bytes[afterRun] == UInt8(ascii: ";"),
            let found = WHATWG.HTML.NamedCharacterReference.index(of: bytes[bytes.startIndex...afterRun])
        {
            return (run.count + 1, WHATWG.HTML.NamedCharacterReference.replacements[found])
        }
        for length in stride(from: run.count, to: 0, by: -1) {
            if let found = WHATWG.HTML.NamedCharacterReference.index(of: run.prefix(length)) {
                return (length, WHATWG.HTML.NamedCharacterReference.replacements[found])
            }
        }
        return nil
    }
}
