import WHATWG_HTML
import WHATWG_HTML_Named_Character_References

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
                code = Swift.min(code &* radix &+ digit, 0x11_0000)
            } else if character == UInt8(ascii: ";") {
                state = .numericCharacterReferenceEnd
            } else {
                report(.missingSemicolonAfterCharacterReference)
                reconsume(in: .numericCharacterReferenceEnd)
            }
        }
    }

    static func digit(_ byte: UInt8, hexadecimal: Bool) -> UInt32? {
        if byte >= 0x30, byte <= 0x39 { return UInt32(byte - 0x30) }
        let lower = lowercased(byte)
        guard hexadecimal, lower >= 0x61, lower <= 0x66 else { return nil }
        return UInt32(lower - 0x61 + 10)
    }

    mutating func namedCharacterReference() {
        guard let match = WHATWG.HTML.NamedCharacterReference.longestMatch(in: rest) else {
            flushReference()
            state = .ambiguousAmpersand
            return
        }
        let isFinished = match.name.last == UInt8(ascii: ";")
        skip(match.name.count)
        if !isFinished, isInAttribute, let next = following,
            next == UInt8(ascii: "=") || Self.isAlphanumeric(next)
        {
            buffer.append(contentsOf: match.name)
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
