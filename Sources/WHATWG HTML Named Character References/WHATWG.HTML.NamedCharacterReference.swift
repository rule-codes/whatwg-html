public import WHATWG_HTML

extension WHATWG.HTML {

    public enum NamedCharacterReference {}
}

extension WHATWG.HTML.NamedCharacterReference {

    public static func characters(named name: some Swift.StringProtocol) -> String? {
        let bytes = Array(name.utf8)
        return index(of: ArraySlice(bytes)).map { replacements[$0] }
    }

    package static func index(of name: ArraySlice<UInt8>) -> Int? {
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
}
