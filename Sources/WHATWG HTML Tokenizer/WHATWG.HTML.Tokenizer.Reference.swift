public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    @frozen public enum Reference {}
}

extension WHATWG.HTML.Tokenizer.Reference {

    public static func characters(named name: some Swift.StringProtocol) -> String? {
        let bytes = Array(name.utf8)
        return index(of: bytes[...]).map { replacements[$0] }
    }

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
