#if Tree
    import WHATWG_HTML
    import WHATWG_Encoding

    extension WHATWG.HTML.Parser {

        struct Sniffed {

            var encoding: WHATWG.Encoding.Encoding

            var confidence: Confidence

            init(_ encoding: WHATWG.Encoding.Encoding, _ confidence: Confidence) {
                self.encoding = encoding
                self.confidence = confidence
            }
        }
    }

    extension WHATWG.HTML.Parser.Sniffed {

        init(
            _ bytes: some Swift.Collection<UInt8>,
            transport: WHATWG.Encoding.Encoding?,
            fallback: WHATWG.Encoding.Encoding
        ) {
            let start = Array(bytes.prefix(1024))
            if let mark = Self.mark(start) ?? transport {
                self.init(mark, .certain)
            } else {
                var scan = WHATWG.HTML.Parser.Prescan(start)
                self.init(scan.encoding() ?? WHATWG.HTML.Parser.Prescan.declaration(start) ?? fallback, .tentative)
            }
        }

        private static func mark(_ bytes: [UInt8]) -> WHATWG.Encoding.Encoding? {
            if bytes.starts(with: [0xEF, 0xBB, 0xBF]) { return .utf8 }
            if bytes.starts(with: [0xFE, 0xFF]) { return .utf16be }
            if bytes.starts(with: [0xFF, 0xFE]) { return .utf16le }
            return nil
        }

        mutating func change(to encoding: WHATWG.Encoding.Encoding) -> WHATWG.Encoding.Encoding? {
            guard confidence == .tentative else { return nil }
            confidence = .certain
            guard self.encoding != .utf16be, self.encoding != .utf16le else { return nil }
            let declared = encoding.declared
            return declared == self.encoding ? nil : declared
        }
    }
#endif
