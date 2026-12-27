public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    public enum Reference {}
}

extension WHATWG.HTML.Tokenizer.Reference {

    public static func character(numbered code: UInt32) -> Unicode.Scalar {
        let remapped = windows1252(code) ?? code
        guard remapped != 0, let scalar = Unicode.Scalar(remapped) else { return "\u{FFFD}" }
        return scalar
    }

    static func windows1252(_ code: UInt32) -> UInt32? {
        guard code >= 0x80 else { return nil }
        let index = Int(code - 0x80)
        return index < replacements.count ? replacements[index] : nil
    }

    static let replacements: [UInt32?] = [
        0x20AC, nil, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
        0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, nil, 0x017D, nil,
        nil, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
        0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, nil, 0x017E, 0x0178,
    ]
}
