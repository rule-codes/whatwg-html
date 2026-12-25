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

        var each: some Swift.Sequence<WHATWG.HTML.Parser.Name.Known> {
            sequence(state: bits) { rest in
                guard rest != 0 else { return nil }
                defer { rest &= rest - 1 }
                return WHATWG.HTML.Parser.Name.Known(rawValue: UInt8(rest.trailingZeroBitCount))
            }
        }

        private static func bit(_ name: WHATWG.HTML.Parser.Name.Known) -> UInt128 {
            1 << UInt128(name.rawValue)
        }
    }
#endif
