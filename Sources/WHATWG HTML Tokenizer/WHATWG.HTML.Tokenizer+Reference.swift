import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    var isInAttribute: Bool {
        returnState == .attributeValueDoubleQuoted || returnState == .attributeValueSingleQuoted
            || returnState == .attributeValueUnquoted
    }

    mutating func flushReference() {
        if isInAttribute {
            value.append(contentsOf: buffer)
        } else {
            emit(buffer)
        }
        buffer.removeAll(keepingCapacity: true)
    }

    mutating func referenceState(_ character: UInt8?) {
        switch state {
        case .characterReference:
            buffer.removeAll(keepingCapacity: true)
            buffer.append(UInt8(ascii: "&"))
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
                    value.append(character)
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
        let first = index
        index += match.length
        let isFinished = input[index - 1] == UInt8(ascii: ";")
        let next: UInt8? = index < input.count ? input[index] : nil
        if !isFinished, isInAttribute, let next, next == UInt8(ascii: "=") || Self.isAlphanumeric(next) {
            buffer.append(contentsOf: input[first..<index])
            flushReference()
        } else {
            if !isFinished {
                report(.missingSemicolonAfterCharacterReference, at: index)
            }
            buffer.removeAll(keepingCapacity: true)
            for byte in match.characters.utf8 { buffer.append(byte) }
            flushReference()
        }
        state = returnState
    }

    mutating func numericCharacterReferenceEnd() {
        switch code {
        case 0: report(.nullCharacterReference, at: index)
        case 0xD800...0xDFFF: report(.surrogateCharacterReference, at: index)
        case 0x11_0000...: report(.characterReferenceOutsideUnicodeRange, at: index)
        case _ where Self.isNoncharacter(code): report(.noncharacterCharacterReference, at: index)
        case _ where code == 0x0D || Self.isControl(code): report(.controlCharacterReference, at: index)
        default: break
        }
        buffer = Array(String(Character(Reference.character(numbered: code))).utf8)
        flushReference()
        state = returnState
    }
}
