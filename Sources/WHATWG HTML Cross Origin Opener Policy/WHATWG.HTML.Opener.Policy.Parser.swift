import WHATWG_HTML

extension WHATWG.HTML.Opener.Policy {

    /// Reads a header field value as a structured field item (RFC 9651, section 4.2).
    struct Parser {

        let bytes: [UInt8]

        var index: Int

        var end: Int

        init(_ bytes: [UInt8]) {
            self.bytes = bytes
            self.index = 0
            self.end = bytes.count
        }
    }
}

extension WHATWG.HTML.Opener.Policy.Parser {

    mutating func policy() throws(WHATWG.HTML.Opener.Policy.Error) -> WHATWG.HTML.Opener.Policy {
        while index < end, bytes[index] == 0x20 || bytes[index] == 0x09 { index += 1 }
        while end > index, bytes[end - 1] == 0x20 || bytes[end - 1] == 0x09 { end -= 1 }

        let start = index
        guard case .token(let token) = try item() else { throw .malformed(at: start) }
        var reportTo: WHATWG.HTML.Opener.Policy.Endpoint?
        while index < end, bytes[index] == 0x3B {
            index += 1
            while index < end, bytes[index] == 0x20 { index += 1 }
            let key = try self.key()
            var value = Item.other
            if index < end, bytes[index] == 0x3D {
                index += 1
                value = try item()
            }
            if key == "report-to" {
                reportTo =
                    if case .string(let name) = value {
                        WHATWG.HTML.Opener.Policy.Endpoint(unchecked: name)
                    } else {
                        nil
                    }
            }
        }
        guard index == end else { throw .malformed(at: index) }
        guard let value = WHATWG.HTML.Opener.Policy.Value(rawValue: token) else { throw .unknown(token) }
        return WHATWG.HTML.Opener.Policy(value, reportTo: reportTo)
    }

    mutating func key() throws(WHATWG.HTML.Opener.Policy.Error) -> String {
        let start = index
        guard index < end, Self.isLowercase(bytes[index]) || bytes[index] == 0x2A else {
            throw .malformed(at: index)
        }
        index += 1
        while index < end, Self.isKeyCharacter(bytes[index]) {
            index += 1
        }
        return String(decoding: bytes[start..<index], as: UTF8.self)
    }

    mutating func item() throws(WHATWG.HTML.Opener.Policy.Error) -> Item {
        guard index < end else { throw .malformed(at: index) }
        let byte = bytes[index]
        switch byte {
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
            guard Self.isAlpha(byte) || byte == 0x2A else { throw .malformed(at: index) }
            return .token(token())
        }
    }

    mutating func token() -> String {
        let start = index
        index += 1
        while index < end, Self.isTokenCharacter(bytes[index]) || bytes[index] == 0x3A || bytes[index] == 0x2F {
            index += 1
        }
        return String(decoding: bytes[start..<index], as: UTF8.self)
    }

    mutating func string() throws(WHATWG.HTML.Opener.Policy.Error) -> String {
        index += 1
        var result: [UInt8] = []
        while index < end {
            let byte = bytes[index]
            index += 1
            switch byte {
            case 0x5C:
                guard index < end, bytes[index] == 0x22 || bytes[index] == 0x5C else {
                    throw .malformed(at: index)
                }
                result.append(bytes[index])
                index += 1

            case 0x22:
                return String(decoding: result, as: UTF8.self)

            case 0x20...0x7E:
                result.append(byte)

            default:
                throw .malformed(at: index - 1)
            }
        }
        throw .malformed(at: index)
    }

    mutating func byteSequence() throws(WHATWG.HTML.Opener.Policy.Error) {
        index += 1
        while index < end {
            let byte = bytes[index]
            if byte == 0x3A {
                index += 1
                return
            }
            guard Self.isAlpha(byte) || Self.isDigit(byte) || byte == 0x2B || byte == 0x2F || byte == 0x3D else {
                throw .malformed(at: index)
            }
            index += 1
        }
        throw .malformed(at: index)
    }

    mutating func boolean() throws(WHATWG.HTML.Opener.Policy.Error) {
        index += 1
        guard index < end, bytes[index] == 0x30 || bytes[index] == 0x31 else { throw .malformed(at: index) }
        index += 1
    }

    /// An integer of up to 15 digits, or a decimal of up to 12 digits, a period and 1 to 3 digits.
    mutating func number() throws(WHATWG.HTML.Opener.Policy.Error) {
        if bytes[index] == 0x2D { index += 1 }
        var integerDigits = 0
        while index < end, Self.isDigit(bytes[index]) {
            integerDigits += 1
            index += 1
        }
        guard integerDigits > 0 else { throw .malformed(at: index) }
        guard index < end, bytes[index] == 0x2E else {
            guard integerDigits <= 15 else { throw .malformed(at: index) }
            return
        }
        guard integerDigits <= 12 else { throw .malformed(at: index) }
        index += 1
        var fractionDigits = 0
        while index < end, Self.isDigit(bytes[index]) {
            fractionDigits += 1
            index += 1
        }
        guard (1...3).contains(fractionDigits) else { throw .malformed(at: index) }
    }
}

extension WHATWG.HTML.Opener.Policy.Parser {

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
