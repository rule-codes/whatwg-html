#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser {

        struct Names {

            private var bits: UInt128
        }
    }

    extension WHATWG.HTML.Parser.Names: ExpressibleByArrayLiteral {

        init(arrayLiteral names: WHATWG.HTML.Parser.Name.Known...) {
            self.bits = names.reduce(0) { $0 | Self.bit($1) }
        }
    }

    extension WHATWG.HTML.Parser.Names {

        func contains(_ name: WHATWG.HTML.Parser.Name.Known) -> Bool {
            bits & Self.bit(name) != 0
        }

        func union(_ others: Self) -> Self {
            var all = self
            all.bits |= others.bits
            return all
        }

        mutating func popFirst() -> WHATWG.HTML.Parser.Name.Known? {
            guard bits != 0 else { return nil }
            defer { bits &= bits &- 1 }
            return WHATWG.HTML.Parser.Name.Known(rawValue: UInt8(truncatingIfNeeded: bits.trailingZeroBitCount))
        }

        private static func bit(_ name: WHATWG.HTML.Parser.Name.Known) -> UInt128 {
            1 << UInt128(name.rawValue)
        }
    }
#endif
