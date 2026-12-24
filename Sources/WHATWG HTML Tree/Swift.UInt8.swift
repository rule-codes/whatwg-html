#if Tree
    extension UInt8 {

        var isHTMLWhitespace: Bool {
            self == 0x20 || self == 0x09 || self == 0x0A || self == 0x0C || self == 0x0D
        }

        var isHTMLLetter: Bool {
            0x61...0x7A ~= self | 0x20
        }

        var lowercasedHTML: UInt8 {
            0x41...0x5A ~= self ? self + 0x20 : self
        }
    }
#endif
