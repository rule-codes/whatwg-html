#if Tree
    import WHATWG_Encoding

    extension WHATWG.Encoding.Encoding {

        var declared: Self {
            switch self {
            case .utf16be, .utf16le: .utf8
            case .xUserDefined: .windows1252
            default: self
            }
        }

        init?(content: some Swift.Collection<UInt8>) {
            var rest = content.dropFirst(0)
            while true {
                guard let word = Self.position(of: "charset", in: rest) else { return nil }
                rest = rest[word...].dropFirst(7).drop { $0.isHTMLWhitespace }
                guard rest.first == UInt8(ascii: "=") else { continue }
                rest = rest.dropFirst().drop { $0.isHTMLWhitespace }
                guard let first = rest.first else { return nil }
                if first == UInt8(ascii: "\"") || first == UInt8(ascii: "'") {
                    rest = rest.dropFirst()
                    guard let end = rest.firstIndex(of: first) else { return nil }
                    self.init(label: String(decoding: rest[..<end], as: UTF8.self))
                } else {
                    let label = rest.prefix { !$0.isHTMLWhitespace && $0 != UInt8(ascii: ";") }
                    self.init(label: String(decoding: label, as: UTF8.self))
                }
                return
            }
        }

        private static func position<Bytes: Swift.Collection<UInt8>>(
            of word: String,
            in bytes: Bytes
        ) -> Bytes.Index? {
            bytes.indices.first { start in
                bytes[start...].prefix(word.utf8.count).elementsEqual(word.utf8) { $0 | 0x20 == $1 }
            }
        }
    }
#endif
