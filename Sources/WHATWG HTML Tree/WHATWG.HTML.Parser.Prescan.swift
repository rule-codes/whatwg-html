#if Tree
    import WHATWG_Encoding
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Prescan {

            private var rest: ArraySlice<UInt8>

            init(_ bytes: some Swift.Sequence<UInt8>) {
                self.rest = ArraySlice(bytes)
            }
        }
    }

    extension WHATWG.HTML.Parser.Prescan {

        mutating func encoding() -> WHATWG.Encoding.Encoding? {
            if rest.starts(with: [0x3C, 0x00, 0x3F, 0x00, 0x78, 0x00]) { return .utf16le }
            if rest.starts(with: [0x00, 0x3C, 0x00, 0x3F, 0x00, 0x78]) { return .utf16be }
            while let first = rest.first {
                let second = byte(at: 1)
                if first != UInt8(ascii: "<") {
                    advance()
                } else if starts(with: "<!--") {
                    rest = rest.dropFirst(2)
                    guard skip(through: "-->") else { return nil }
                } else if starts(with: "<meta"), let next = byte(at: 5), next.isHTMLWhitespace || next == UInt8(ascii: "/") {
                    rest = rest.dropFirst(5)
                    if let found = meta() { return found }
                } else if second?.isHTMLLetter ?? false
                    || (second == UInt8(ascii: "/") && byte(at: 2)?.isHTMLLetter ?? false)
                {
                    rest = rest.drop { !$0.isHTMLWhitespace && $0 != UInt8(ascii: ">") }
                    while attribute() != nil {}
                } else if second == UInt8(ascii: "!") || second == UInt8(ascii: "/") || second == UInt8(ascii: "?") {
                    guard skip(through: ">") else { return nil }
                } else {
                    advance()
                }
            }
            return nil
        }

        static func declaration(_ bytes: [UInt8]) -> WHATWG.Encoding.Encoding? {
            guard bytes.starts(with: "<?xml".utf8), bytes.contains(UInt8(ascii: ">")) else { return nil }
            var scan = Self(bytes.prefix { $0 != UInt8(ascii: ">") })
            guard scan.skip(through: "encoding") else { return nil }
            scan.skipControls()
            guard scan.rest.popFirst() == UInt8(ascii: "=") else { return nil }
            scan.skipControls()
            guard let quote = scan.rest.popFirst(), quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'"),
                scan.rest.contains(quote)
            else { return nil }
            let label = scan.rest.prefix { $0 != quote }
            guard label.allSatisfy({ $0 > 0x20 }) else { return nil }
            let found = WHATWG.Encoding.Encoding(label: String(decoding: label, as: UTF8.self))
            return found == .utf16be || found == .utf16le ? .utf8 : found
        }

        private mutating func skipControls() {
            rest = rest.drop { $0 <= 0x20 }
        }

        private mutating func meta() -> WHATWG.Encoding.Encoding? {
            var names: Set<[UInt8]> = []
            var hasPragma = false
            var needsPragma: Bool?
            var charset: WHATWG.Encoding.Encoding?
            while let (name, value) = attribute() {
                guard names.insert(name).inserted else { continue }
                if name.elementsEqual("http-equiv".utf8) {
                    hasPragma = value.elementsEqual("content-type".utf8)
                } else if name.elementsEqual("content".utf8) {
                    if needsPragma == nil, let found = WHATWG.Encoding.Encoding(content: value) {
                        charset = found
                        needsPragma = true
                    }
                } else if name.elementsEqual("charset".utf8) {
                    charset = WHATWG.Encoding.Encoding(label: String(decoding: value, as: UTF8.self))
                    needsPragma = false
                }
            }
            guard !rest.isEmpty, let needsPragma, !needsPragma || hasPragma else { return nil }
            return charset?.declared
        }

        private mutating func attribute() -> (name: [UInt8], value: [UInt8])? {
            rest = rest.drop { $0.isHTMLWhitespace || $0 == UInt8(ascii: "/") }
            guard let first = rest.first, first != UInt8(ascii: ">") else { return nil }
            var name: [UInt8] = []
            while let next = rest.first, !next.isHTMLWhitespace, next != UInt8(ascii: "=") || name.isEmpty {
                if next == UInt8(ascii: "/") || next == UInt8(ascii: ">") { return (name, []) }
                name.append(next.lowercasedHTML)
                advance()
            }
            rest = rest.drop(while: \.isHTMLWhitespace)
            guard rest.first == UInt8(ascii: "=") else { return (name, []) }
            advance()
            rest = rest.drop(while: \.isHTMLWhitespace)
            return (name, value())
        }

        private mutating func value() -> [UInt8] {
            let quote = rest.first
            guard quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'") else {
                return take { !$0.isHTMLWhitespace && $0 != UInt8(ascii: ">") }
            }
            advance()
            defer { advance() }
            return take { $0 != quote }
        }

        private mutating func take(while belongs: (UInt8) -> Bool) -> [UInt8] {
            let taken = rest.prefix(while: belongs)
            rest = rest.dropFirst(taken.count)
            return taken.map(\.lowercasedHTML)
        }

        private mutating func advance() {
            rest = rest.dropFirst()
        }

        private func byte(at distance: Int) -> UInt8? {
            rest.dropFirst(distance).first
        }

        private func starts(with word: String) -> Bool {
            rest.prefix(word.utf8.count).elementsEqual(word.utf8) { $0.lowercasedHTML == $1 }
        }

        private mutating func skip(through word: String) -> Bool {
            while !rest.starts(with: word.utf8) {
                guard rest.popFirst() != nil else { return false }
            }
            rest = rest.dropFirst(word.utf8.count)
            return true
        }
    }
#endif
