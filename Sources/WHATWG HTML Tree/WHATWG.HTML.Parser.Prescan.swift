#if Tree
    import WHATWG_Encoding
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Prescan {

            let bytes: [UInt8]

            var position: Int

            init(_ bytes: [UInt8]) {
                self.bytes = bytes
                self.position = 0
            }
        }
    }

    extension WHATWG.HTML.Parser.Prescan {

        mutating func encoding() -> WHATWG.Encoding.Encoding? {
            if bytes.starts(with: [0x3C, 0x00, 0x3F, 0x00, 0x78, 0x00]) { return .utf16le }
            if bytes.starts(with: [0x00, 0x3C, 0x00, 0x3F, 0x00, 0x78]) { return .utf16be }
            while position < bytes.count {
                if bytes[position] != UInt8(ascii: "<") {
                    position += 1
                } else if starts(with: "<!--") {
                    guard let end = position(after: "-->", from: position + 2) else { return nil }
                    position = end
                } else if starts(with: "<meta"), let next = byte(at: 5), next.isHTMLWhitespace || next == UInt8(ascii: "/") {
                    position += 5
                    if let found = meta() { return found }
                    position += 1
                } else if byte(at: 1)?.isHTMLLetter ?? false
                    || (byte(at: 1) == UInt8(ascii: "/") && byte(at: 2)?.isHTMLLetter ?? false)
                {
                    while let next = byte(at: 0), !next.isHTMLWhitespace, next != UInt8(ascii: ">") { position += 1 }
                    while attribute() != nil {}
                    position += 1
                } else if let next = byte(at: 1),
                    next == UInt8(ascii: "!") || next == UInt8(ascii: "/") || next == UInt8(ascii: "?")
                {
                    guard let end = position(after: ">", from: position) else { return nil }
                    position = end
                } else {
                    position += 1
                }
            }
            return nil
        }

        static func declaration(_ bytes: [UInt8]) -> WHATWG.Encoding.Encoding? {
            var scan = Self(bytes)
            guard bytes.starts(with: "<?xml".utf8), let end = bytes.firstIndex(of: UInt8(ascii: ">")),
                let word = scan.position(after: "encoding", from: 0), word <= end
            else { return nil }
            scan.position = word
            scan.skipControls()
            guard scan.byte(at: 0) == UInt8(ascii: "=") else { return nil }
            scan.position += 1
            scan.skipControls()
            guard let quote = scan.byte(at: 0), quote == UInt8(ascii: "\"") || quote == UInt8(ascii: "'") else { return nil }
            let rest = bytes[(scan.position + 1)...]
            guard let close = rest.firstIndex(of: quote) else { return nil }
            let label = rest[..<close]
            guard label.allSatisfy({ $0 > 0x20 }) else { return nil }
            let found = WHATWG.Encoding.Encoding(label: String(decoding: label, as: UTF8.self))
            return found == .utf16be || found == .utf16le ? .utf8 : found
        }

        private mutating func skipControls() {
            while let next = byte(at: 0), next <= 0x20 { position += 1 }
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
            guard position < bytes.count, let needsPragma, !needsPragma || hasPragma else { return nil }
            return charset?.declared
        }

        private mutating func attribute() -> (name: [UInt8], value: [UInt8])? {
            while let next = byte(at: 0), next.isHTMLWhitespace || next == UInt8(ascii: "/") { position += 1 }
            guard let first = byte(at: 0), first != UInt8(ascii: ">") else { return nil }
            var name: [UInt8] = []
            while let next = byte(at: 0), !next.isHTMLWhitespace, next != UInt8(ascii: "=") || name.isEmpty {
                if next == UInt8(ascii: "/") || next == UInt8(ascii: ">") { return (name, []) }
                name.append(next.lowercasedHTML)
                position += 1
            }
            while let next = byte(at: 0), next.isHTMLWhitespace { position += 1 }
            guard byte(at: 0) == UInt8(ascii: "=") else { return (name, []) }
            position += 1
            while let next = byte(at: 0), next.isHTMLWhitespace { position += 1 }
            return (name, value())
        }

        private mutating func value() -> [UInt8] {
            var value: [UInt8] = []
            guard let first = byte(at: 0) else { return value }
            if first == UInt8(ascii: "\"") || first == UInt8(ascii: "'") {
                position += 1
                while let next = byte(at: 0), next != first {
                    value.append(next.lowercasedHTML)
                    position += 1
                }
                position += 1
            } else {
                while let next = byte(at: 0), !next.isHTMLWhitespace, next != UInt8(ascii: ">") {
                    value.append(next.lowercasedHTML)
                    position += 1
                }
            }
            return value
        }

        private func byte(at distance: Int) -> UInt8? {
            position + distance < bytes.count ? bytes[position + distance] : nil
        }

        private func starts(with word: String) -> Bool {
            bytes[position...].prefix(word.utf8.count).elementsEqual(word.utf8) { $0.lowercasedHTML == $1 }
        }

        private func position(after word: String, from start: Int) -> Int? {
            let length = word.utf8.count
            guard start + length <= bytes.count else { return nil }
            return (start...(bytes.count - length)).first { bytes[$0...].starts(with: word.utf8) }.map { $0 + length }
        }
    }
#endif
