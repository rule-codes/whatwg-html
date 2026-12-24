import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    var isInAttribute: Bool {
        returnState == .attributeValueDoubleQuoted || returnState == .attributeValueSingleQuoted
            || returnState == .attributeValueUnquoted
    }

    mutating func flushReference() {
        if isInAttribute {
            attribute?.value.append(contentsOf: buffer)
        } else {
            emit(buffer)
        }
        buffer = []
    }

    mutating func referenceState(_ character: UInt8?) {
        switch state {
        case .characterReference:
            buffer = [UInt8(ascii: "&")]
            if let character, Self.isAlphanumeric(character) {
                reconsume(in: .namedCharacterReference)
            } else if character == UInt8(ascii: "#") {
                buffer.append(UInt8(ascii: "#"))
                state = .numericCharacterReference
            } else {
                flushReference()
                reconsume(in: returnState)
            }

        case .ambiguousAmpersand:
            if let character, Self.isAlphanumeric(character) {
                if isInAttribute {
                    attribute?.value.append(character)
                } else {
                    emit(character)
                }
            } else {
                if character == UInt8(ascii: ";") {
                    report(.unknownNamedCharacterReference)
                }
                reconsume(in: returnState)
            }

        case .numericCharacterReference:
            code = 0
            if let character, character == UInt8(ascii: "x") || character == UInt8(ascii: "X") {
                buffer.append(character)
                state = .hexadecimalCharacterReferenceStart
            } else {
                reconsume(in: .decimalCharacterReferenceStart)
            }

        case .hexadecimalCharacterReferenceStart, .decimalCharacterReferenceStart:
            let hexadecimal = state == .hexadecimalCharacterReferenceStart
            if let character, Self.digit(character, hexadecimal: hexadecimal) != nil {
                reconsume(in: hexadecimal ? .hexadecimalCharacterReference : .decimalCharacterReference)
            } else {
                report(.absenceOfDigitsInNumericCharacterReference)
                flushReference()
                reconsume(in: returnState)
            }

        default:
            let hexadecimal = state == .hexadecimalCharacterReference
            if let character, let digit = Self.digit(character, hexadecimal: hexadecimal) {
                let radix: UInt32 = hexadecimal ? 16 : 10
                code = Swift.min(code * radix + digit, 0x11_0000)
            } else if character == UInt8(ascii: ";") {
                state = .numericCharacterReferenceEnd
            } else {
                report(.missingSemicolonAfterCharacterReference)
                reconsume(in: .numericCharacterReferenceEnd)
            }
        }
    }

    static func digit(_ byte: UInt8, hexadecimal: Bool) -> UInt32? {
        if isDigit(byte) {
            return UInt32(byte - UInt8(ascii: "0"))
        }
        guard hexadecimal else { return nil }
        let lower = lowercased(byte)
        guard lower >= UInt8(ascii: "a"), lower <= UInt8(ascii: "f") else { return nil }
        return UInt32(lower - UInt8(ascii: "a") + 10)
    }

    mutating func namedCharacterReference() {
        guard let match = Reference.longestMatch(in: input[index...]) else {
            flushReference()
            state = .ambiguousAmpersand
            return
        }
        let matched = input[index..<(index + match.length)]
        index += match.length
        buffer.append(contentsOf: matched)
        let next: UInt8? = index < input.count ? input[index] : nil
        if isInAttribute, matched.last != UInt8(ascii: ";"),
            let next, next == UInt8(ascii: "=") || Self.isAlphanumeric(next)
        {
            flushReference()
        } else {
            if matched.last != UInt8(ascii: ";") {
                report(.missingSemicolonAfterCharacterReference, at: index)
            }
            buffer = Array(match.characters.utf8)
            flushReference()
        }
        state = returnState
    }

    mutating func numericCharacterReferenceEnd() {
        var value = code
        switch value {
        case 0:
            report(.nullCharacterReference, at: index)
            value = 0xFFFD

        case 0xD800...0xDFFF:
            report(.surrogateCharacterReference, at: index)
            value = 0xFFFD

        case 0x11_0000...:
            report(.characterReferenceOutsideUnicodeRange, at: index)
            value = 0xFFFD

        case _ where Self.isNoncharacter(value):
            report(.noncharacterCharacterReference, at: index)

        case _ where value == 0x0D || Self.isControl(value):
            report(.controlCharacterReference, at: index)
            guard 0x80...0x9F ~= value else { break }
            value = Self.windows1252[Int(value - 0x80)] ?? value

        default:
            break
        }
        guard let scalar = Unicode.Scalar(value) else { preconditionFailure() }
        buffer = Array(String(Character(scalar)).utf8)
        flushReference()
        state = returnState
    }

    static let windows1252: [UInt32?] = [
        0x20AC, nil, 0x201A, 0x0192, 0x201E, 0x2026, 0x2020, 0x2021,
        0x02C6, 0x2030, 0x0160, 0x2039, 0x0152, nil, 0x017D, nil,
        nil, 0x2018, 0x2019, 0x201C, 0x201D, 0x2022, 0x2013, 0x2014,
        0x02DC, 0x2122, 0x0161, 0x203A, 0x0153, nil, 0x017E, 0x0178,
    ]
}
