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

        init?(content: some Swift.Sequence<UInt8>) {
            var rest = ArraySlice(content)
            while true {
                while !Self.isCharset(rest.prefix(7)) {
                    guard rest.popFirst() != nil else { return nil }
                }
                rest = rest.dropFirst(7).drop(while: \.isHTMLWhitespace)
                guard rest.first == UInt8(ascii: "=") else { continue }
                rest = rest.dropFirst().drop(while: \.isHTMLWhitespace)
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

        private static func isCharset(_ word: ArraySlice<UInt8>) -> Bool {
            word.elementsEqual("charset".utf8) { $0 | 0x20 == $1 }
        }
    }
#endif
