import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    struct Parser {

        var rest: ArraySlice<UInt8>

        init(_ bytes: [UInt8]) {
            self.rest = bytes[...]
        }
    }
}

extension WHATWG.HTML.Opener.Policy.Parser {

    mutating func policy() throws(WHATWG.HTML.Opener.Policy.Error) -> WHATWG.HTML.Opener.Policy {
        rest = rest.drop(while: Self.isWhitespace)
        while let last = rest.last, Self.isWhitespace(last) { _ = rest.popLast() }

        let start = rest.startIndex
        guard case .token(let token) = try item() else { throw .malformed(at: start) }
        var reportTo: WHATWG.HTML.Opener.Policy.Endpoint?
        while take(0x3B) {
            rest = rest.drop { $0 == 0x20 }
            let key = try self.key()
            let value = take(0x3D) ? try item() : .other
            if key == "report-to" {
                reportTo =
                    if case .string(let name) = value {
                        WHATWG.HTML.Opener.Policy.Endpoint(unchecked: name)
                    } else {
                        nil
                    }
            }
        }
        guard rest.isEmpty else { throw malformed }
        guard let value = WHATWG.HTML.Opener.Policy.Value(rawValue: token) else { throw .unknown(token) }
        return WHATWG.HTML.Opener.Policy(value, reportTo: reportTo)
    }

    var malformed: WHATWG.HTML.Opener.Policy.Error { .malformed(at: rest.startIndex) }

    mutating func take(_ byte: UInt8) -> Bool {
        guard rest.first == byte else { return false }
        rest = rest.dropFirst()
        return true
    }

    mutating func takeText(while belongs: (UInt8) -> Bool) -> String {
        let text = rest.prefix(while: belongs)
        rest = rest.dropFirst(text.count)
        return String(decoding: text, as: UTF8.self)
    }

    mutating func takeDigits() -> Int {
        let count = rest.prefix(while: Self.isDigit).count
        rest = rest.dropFirst(count)
        return count
    }

    mutating func key() throws(WHATWG.HTML.Opener.Policy.Error) -> String {
        guard let first = rest.first, Self.isLowercase(first) || first == 0x2A else { throw malformed }
        return takeText(while: Self.isKeyCharacter)
    }

    mutating func item() throws(WHATWG.HTML.Opener.Policy.Error) -> Item {
        guard let first = rest.first else { throw malformed }
        switch first {
        case 0x22:
            return .string(try string())

        case 0x3A:
            try byteSequence()
            return .other

        case 0x3F:
            try boolean()
            return .other

        case 0x2D, 0x30...0x39:
            try number()
            return .other

        default:
            guard Self.isAlpha(first) || first == 0x2A else { throw malformed }
            return .token(takeText { Self.isTokenCharacter($0) || $0 == 0x3A || $0 == 0x2F })
        }
    }

    mutating func string() throws(WHATWG.HTML.Opener.Policy.Error) -> String {
        rest = rest.dropFirst()
        var result: [UInt8] = []
        while let byte = rest.first {
            switch byte {
            case 0x5C:
                rest = rest.dropFirst()
                guard let escaped = rest.first, escaped == 0x22 || escaped == 0x5C else { throw malformed }
                result.append(escaped)

            case 0x22:
                rest = rest.dropFirst()
                return String(decoding: result, as: UTF8.self)

            case 0x20...0x7E:
                result.append(byte)

            default:
                throw malformed
            }
            rest = rest.dropFirst()
        }
        throw malformed
    }

    mutating func byteSequence() throws(WHATWG.HTML.Opener.Policy.Error) {
        rest = rest.dropFirst().drop {
            Self.isAlpha($0) || Self.isDigit($0) || $0 == 0x2B || $0 == 0x2F || $0 == 0x3D
        }
        guard take(0x3A) else { throw malformed }
    }

    mutating func boolean() throws(WHATWG.HTML.Opener.Policy.Error) {
        rest = rest.dropFirst()
        guard take(0x30) || take(0x31) else { throw malformed }
    }

    mutating func number() throws(WHATWG.HTML.Opener.Policy.Error) {
        _ = take(0x2D)
        let integerDigits = takeDigits()
        guard integerDigits > 0 else { throw malformed }
        guard rest.first == 0x2E else {
            guard integerDigits <= 15 else { throw malformed }
            return
        }
        guard integerDigits <= 12 else { throw malformed }
        rest = rest.dropFirst()
        guard (1...3).contains(takeDigits()) else { throw malformed }
    }
}

extension WHATWG.HTML.Opener.Policy.Parser {

    static func isWhitespace(_ byte: UInt8) -> Bool { byte == 0x20 || byte == 0x09 }

    static func isAlpha(_ byte: UInt8) -> Bool {
        (0x41...0x5A).contains(byte) || isLowercase(byte)
    }

    static func isLowercase(_ byte: UInt8) -> Bool { (0x61...0x7A).contains(byte) }

    static func isDigit(_ byte: UInt8) -> Bool { (0x30...0x39).contains(byte) }

    static func isKeyCharacter(_ byte: UInt8) -> Bool {
        isLowercase(byte) || isDigit(byte) || byte == 0x5F || byte == 0x2D || byte == 0x2E || byte == 0x2A
    }

    static func isTokenCharacter(_ byte: UInt8) -> Bool {
        if isAlpha(byte) || isDigit(byte) { return true }
        switch byte {
        case 0x21, 0x23, 0x24, 0x25, 0x26, 0x27, 0x2A, 0x2B, 0x2D, 0x2E, 0x5E, 0x5F, 0x60, 0x7C, 0x7E:
            return true

        default:
            return false
        }
    }
}
