import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func doctypeState(_ character: UInt8?) {
        guard let character else {
            if state != .bogusDoctype {
                report(.eofInDoctype)
            }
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
                if character != UInt8(ascii: ">") {
                    report(.missingWhitespaceBeforeDoctypeName)
                }
                reconsume(in: .beforeDoctypeName)
            }

        case .beforeDoctypeName:
            if whitespace { return }
            if character == UInt8(ascii: ">") {
                report(.missingDoctypeName)
                startDoctype()
                emitDoctype(forceQuirks: true)
                state = .data
                return
            }
            if character == 0x00 {
                report(.unexpectedNullCharacter)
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
                if character == 0x00 {
                    report(.unexpectedNullCharacter)
                }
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
                report(.invalidCharacterSequenceAfterDoctypeName, at: index)
                forceQuirks = true
                state = .bogusDoctype
            }

        default:
            if character == UInt8(ascii: ">") {
                emitDoctype()
                state = .data
            } else if character == 0x00 {
                report(.unexpectedNullCharacter)
            }
        }
    }

    mutating func doctypeIdentifierState(_ character: UInt8?) {
        guard let character else {
            report(.eofInDoctype)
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
                report(.unexpectedCharacterAfterDoctypeSystemIdentifier)
                reconsume(in: .bogusDoctype)
                return
            }
            reportMissingWhitespace()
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
            if !complete {
                report(publicSide ? .missingDoctypePublicIdentifier : .missingDoctypeSystemIdentifier)
            }
            emitDoctype(forceQuirks: !complete)
            state = .data

        default:
            if state == .afterDoctypeSystemIdentifier {
                report(.unexpectedCharacterAfterDoctypeSystemIdentifier)
            } else {
                report(
                    publicSide
                        ? .missingQuoteBeforeDoctypePublicIdentifier : .missingQuoteBeforeDoctypeSystemIdentifier
                )
                forceQuirks = true
            }
            reconsume(in: .bogusDoctype)
        }
    }

    mutating func reportMissingWhitespace() {
        switch state {
        case .afterDoctypePublicKeyword: report(.missingWhitespaceAfterDoctypePublicKeyword)
        case .afterDoctypeSystemKeyword: report(.missingWhitespaceAfterDoctypeSystemKeyword)
        case .afterDoctypePublicIdentifier: report(.missingWhitespaceBetweenDoctypePublicAndSystemIdentifiers)
        default: break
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
            report(isPublic ? .abruptDoctypePublicIdentifier : .abruptDoctypeSystemIdentifier)
            emitDoctype(forceQuirks: true)
            state = .data

        default:
            if character == 0x00 {
                report(.unexpectedNullCharacter)
            }
            let bytes = character == 0x00 ? Self.replacement : [character]
            if isPublic {
                publicIdentifier?.append(contentsOf: bytes)
            } else {
                systemIdentifier?.append(contentsOf: bytes)
            }
        }
    }
}
