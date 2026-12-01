public import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// The named character references of HTML 13.5, from WHATWG's `entities.json`.
    public enum Reference {}
}

extension WHATWG.HTML.Tokenizer.Reference {

    /// The characters of the named character reference with exactly this name, given without
    /// the ampersand, such as `amp;` or `amp`. Nil when the table does not have the name.
    public static func characters(named name: some Swift.StringProtocol) -> String? {
        let bytes = Array(name.utf8)
        return index(of: bytes[...]).map { replacements[$0] }
    }

    /// The index in the table of the name with exactly these bytes.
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

    /// The longest name in the table that the bytes start with: its length and its characters.
    ///
    /// Names are ASCII letters and digits, and some end with a semicolon, so the candidates are
    /// the letters and digits at the start, with a semicolon after them when there is one,
    /// and then each shorter run of them.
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
