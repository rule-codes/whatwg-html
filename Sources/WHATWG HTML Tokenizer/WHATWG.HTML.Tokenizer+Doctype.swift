import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func doctypeState(_ character: UInt8?) {
        guard let character else {
            if state == .doctype || state == .beforeDoctypeName {
                startDoctype()
            }
            emitDoctype(forceQuirks: state != .bogusDoctype)
            endOfFile()
            return
        }
        let whitespace = Self.isWhitespace(character)
        switch state {
        case .doctype:
            if whitespace {
                state = .beforeDoctypeName
            } else {
                reconsume(in: .beforeDoctypeName)
            }

        case .beforeDoctypeName:
            if whitespace { return }
            if character == UInt8(ascii: ">") {
                startDoctype()
                emitDoctype(forceQuirks: true)
                state = .data
                return
            }
            startDoctype(name: character == 0x00 ? Self.replacement : [Self.lowercased(character)])
            state = .doctypeName

        case .doctypeName:
            if whitespace {
                state = .afterDoctypeName
            } else if character == UInt8(ascii: ">") {
                emitDoctype()
                state = .data
            } else {
                doctypeName?.append(contentsOf: character == 0x00 ? Self.replacement : [Self.lowercased(character)])
            }

        case .afterDoctypeName:
            if whitespace { return }
            if character == UInt8(ascii: ">") {
                emitDoctype()
                state = .data
                return
            }
            index -= 1
            if lookahead("public") {
                index += 6
                state = .afterDoctypePublicKeyword
            } else if lookahead("system") {
                index += 6
                state = .afterDoctypeSystemKeyword
            } else {
                forceQuirks = true
                state = .bogusDoctype
            }

        default:
            if character == UInt8(ascii: ">") {
                emitDoctype()
                state = .data
            }
        }
    }

    mutating func doctypeIdentifierState(_ character: UInt8?) {
        guard let character else {
            emitDoctype(forceQuirks: true)
            endOfFile()
            return
        }
        switch state {
        case .doctypePublicIdentifierDoubleQuoted, .doctypePublicIdentifierSingleQuoted,
            .doctypeSystemIdentifierDoubleQuoted, .doctypeSystemIdentifierSingleQuoted:
            quotedIdentifier(character)

        default:
            beforeOrAfterIdentifier(character)
        }
    }

    mutating func beforeOrAfterIdentifier(_ character: UInt8) {
        if Self.isWhitespace(character) {
            switch state {
            case .afterDoctypePublicKeyword: state = .beforeDoctypePublicIdentifier
            case .afterDoctypeSystemKeyword: state = .beforeDoctypeSystemIdentifier
            case .afterDoctypePublicIdentifier: state = .betweenDoctypePublicAndSystemIdentifiers
            default: break
            }
            return
        }
        let publicSide = state == .afterDoctypePublicKeyword || state == .beforeDoctypePublicIdentifier
        switch character {
        case UInt8(ascii: "\""), UInt8(ascii: "'"):
            guard state != .afterDoctypeSystemIdentifier else {
                reconsume(in: .bogusDoctype)
                return
            }
            let double = character == UInt8(ascii: "\"")
            if publicSide {
                publicIdentifier = []
                state = double ? .doctypePublicIdentifierDoubleQuoted : .doctypePublicIdentifierSingleQuoted
            } else {
                systemIdentifier = []
                state = double ? .doctypeSystemIdentifierDoubleQuoted : .doctypeSystemIdentifierSingleQuoted
            }

        case UInt8(ascii: ">"):
            let complete =
                state == .afterDoctypePublicIdentifier || state == .betweenDoctypePublicAndSystemIdentifiers
                || state == .afterDoctypeSystemIdentifier
            emitDoctype(forceQuirks: !complete)
            state = .data

        default:
            if state != .afterDoctypeSystemIdentifier {
                forceQuirks = true
            }
            reconsume(in: .bogusDoctype)
        }
    }

    mutating func quotedIdentifier(_ character: UInt8) {
        let isPublic =
            state == .doctypePublicIdentifierDoubleQuoted || state == .doctypePublicIdentifierSingleQuoted
        let quote =
            state == .doctypePublicIdentifierDoubleQuoted || state == .doctypeSystemIdentifierDoubleQuoted
            ? UInt8(ascii: "\"") : UInt8(ascii: "'")
        switch character {
        case quote:
            state = isPublic ? .afterDoctypePublicIdentifier : .afterDoctypeSystemIdentifier

        case UInt8(ascii: ">"):
            emitDoctype(forceQuirks: true)
            state = .data

        default:
            let bytes = character == 0x00 ? Self.replacement : [character]
            if isPublic {
                publicIdentifier?.append(contentsOf: bytes)
            } else {
                systemIdentifier?.append(contentsOf: bytes)
            }
        }
    }
}
