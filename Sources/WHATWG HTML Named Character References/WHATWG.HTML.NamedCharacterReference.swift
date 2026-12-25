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
        let key = key(name)
        guard name.count >= 8 else { return short[key] }
        var low = 0
        var high = names.count
        while low < high {
            let middle = (low + high) / 2
            let found = keys[middle]
            let order = found != key ? (found < key ? -1 : 1) : order(of: names[middle], name)
            if order == 0 { return middle }
            if order < 0 { low = middle + 1 } else { high = middle }
        }
        return nil
    }

    private static let keys: [UInt64] = names.map { key($0.utf8) }

    private static let short = Dictionary(
        uniqueKeysWithValues: names.indices.lazy.filter { names[$0].utf8.count < 8 }.map { (keys[$0], $0) }
    )

    private static func key(_ name: some Swift.Collection<UInt8>) -> UInt64 {
        var key: UInt64 = 0
        var shift: UInt64 = 64
        for byte in name.prefix(8) {
            shift -= 8
            key |= UInt64(byte) << shift
        }
        return key
    }

    private static func order(of candidate: String, _ name: ArraySlice<UInt8>) -> Int {
        var position = name.startIndex
        for byte in candidate.utf8 {
            guard position < name.endIndex else { return 1 }
            if byte != name[position] { return byte < name[position] ? -1 : 1 }
            position += 1
        }
        return position == name.endIndex ? 0 : -1
    }
}
