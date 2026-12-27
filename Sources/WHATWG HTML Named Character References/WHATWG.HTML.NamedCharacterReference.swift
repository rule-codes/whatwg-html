public import WHATWG_HTML

extension WHATWG.HTML {

    public enum NamedCharacterReference {}
}

extension WHATWG.HTML.NamedCharacterReference {

    public static func characters(named name: some Swift.StringProtocol) -> String? {
        let name = ArraySlice(Array(name.utf8))
        guard name.count >= 8 else { return short[key(name)] }
        return long[key(name)]?.first { $0.name.utf8.elementsEqual(name) }?.characters
    }

    package static func longestMatch(
        in bytes: ArraySlice<UInt8>
    ) -> (name: ArraySlice<UInt8>, characters: String)? {
        let run = bytes.prefix(7).prefix(while: isAlphanumeric)
        if run.count == 7, let match = long[key(bytes)]?.last(where: { bytes.starts(with: $0.name.utf8) }) {
            return (bytes.prefix(match.name.utf8.count), match.characters)
        }
        var name = bytes.prefix(run.prefix(6).count + 1)
        while !name.isEmpty {
            if let characters = short[key(name)] { return (name, characters) }
            name = name.dropLast()
        }
        return nil
    }

    private static func isAlphanumeric(_ byte: UInt8) -> Bool {
        switch byte {
        case 0x30...0x39, 0x41...0x5A, 0x61...0x7A: true
        default: false
        }
    }

    private static let short: [UInt64: String] = {
        var short: [UInt64: String] = [:]
        for (name, characters) in zip(names, replacements) where name.utf8.count < 8 {
            short[key(name.utf8)] = characters
        }
        return short
    }()

    private static let long = Dictionary(
        grouping: zip(names, replacements).lazy.filter { $0.0.utf8.count >= 8 }.map { (name: $0, characters: $1) }
    ) { key($0.name.utf8) }

    private static func key(_ name: some Swift.Collection<UInt8>) -> UInt64 {
        var key: UInt64 = name.count < 8 ? UInt64(name.count) : 0
        for byte in name.prefix(8) { key = key << 8 | UInt64(byte) }
        return key
    }
}
