import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func tagState(_ character: UInt8?) {
        switch state {
        case .tagOpen:
            tagOpen(character)

        case .endTagOpen:
            endTagOpen(character)

        case .tagName:
            guard let character else {
                report(.eofInTag)
                endOfFile()
                return
            }
            if Self.isWhitespace(character) {
                state = .beforeAttributeName
            } else if character == UInt8(ascii: "/") {
                state = .selfClosingStartTag
            } else if character == UInt8(ascii: ">") {
                emitTag()
            } else if character == 0x00 {
                report(.unexpectedNullCharacter)
                tagName.append(contentsOf: Self.replacement)
            } else {
                tagName.append(Self.lowercased(character))
                takeTagName()
            }

        default:
            guard let character else {
                report(.eofInTag)
                endOfFile()
                return
            }
            if character == UInt8(ascii: ">") {
                tagSelfClosing = true
                emitTag()
            } else {
                report(.unexpectedSolidusInTag)
                reconsume(in: .beforeAttributeName)
            }
        }
    }

    mutating func tagOpen(_ character: UInt8?) {
        guard let character else {
            report(.eofBeforeTagName)
            emit(UInt8(ascii: "<"))
            endOfFile()
            return
        }
        switch character {
        case UInt8(ascii: "!"):
            state = .markupDeclarationOpen

        case UInt8(ascii: "/"):
            state = .endTagOpen

        case UInt8(ascii: "?"):
            buffer = []
            state = .processingInstructionOpen

        case _ where Self.isAlpha(character):
            startTag(end: false)
            reconsume(in: .tagName)

        default:
            report(.invalidFirstCharacterOfTagName)
            emit(UInt8(ascii: "<"))
            reconsume(in: .data)
        }
    }

    mutating func endTagOpen(_ character: UInt8?) {
        guard let character else {
            report(.eofBeforeTagName)
            emit(Array("</".utf8))
            endOfFile()
            return
        }
        if Self.isAlpha(character) {
            startTag(end: true)
            reconsume(in: .tagName)
        } else if character == UInt8(ascii: ">") {
            report(.missingEndTagName)
            state = .data
        } else {
            report(.invalidFirstCharacterOfTagName)
            comment = []
            reconsume(in: .bogusComment)
        }
    }

    mutating func attributeState(_ character: UInt8?) {
        switch state {
        case .beforeAttributeName:
            guard let character, character != UInt8(ascii: "/"), character != UInt8(ascii: ">") else {
                reconsume(in: .afterAttributeName)
                return
            }
            if Self.isWhitespace(character) { return }
            if character == UInt8(ascii: "=") {
                report(.unexpectedEqualsSignBeforeAttributeName)
                startAttribute()
                names.append(character)
                state = .attributeName
            } else if !takeQuotedAttribute() {
                startAttribute()
                reconsume(in: .attributeName)
            }

        case .attributeName:
            guard let character, !Self.isWhitespace(character), character != UInt8(ascii: "/"),
                character != UInt8(ascii: ">")
            else {
                nameAttribute()
                reconsume(in: .afterAttributeName)
                return
            }
            switch character {
            case UInt8(ascii: "="):
                nameAttribute()
                enterValue()

            case 0x00:
                report(.unexpectedNullCharacter)
                names.append(Self.replacement)

            case UInt8(ascii: "\""), UInt8(ascii: "'"), UInt8(ascii: "<"):
                report(.unexpectedCharacterInAttributeName)
                names.append(character)

            default:
                names.append(Self.lowercased(character))
                takeAttributeName()
            }

        case .afterAttributeName:
            guard let character else {
                report(.eofInTag)
                endOfFile()
                return
            }
            if Self.isWhitespace(character) { return }
            switch character {
            case UInt8(ascii: "/"):
                state = .selfClosingStartTag

            case UInt8(ascii: "="):
                enterValue()

            case UInt8(ascii: ">"):
                emitTag()

            default:
                startAttribute()
                reconsume(in: .attributeName)
            }

        case .beforeAttributeValue:
            if let character, Self.isWhitespace(character) { return }
            switch character {
            case UInt8(ascii: "\""):
                state = .attributeValueDoubleQuoted
                valuePlace = index..<index

            case UInt8(ascii: "'"):
                state = .attributeValueSingleQuoted
                valuePlace = index..<index

            case UInt8(ascii: ">"):
                report(.missingAttributeValue)
                emitTag()

            default:
                reconsume(in: .attributeValueUnquoted)
                valuePlace = index..<index
            }

        case .afterAttributeValueQuoted:
            guard let character else {
                report(.eofInTag)
                endOfFile()
                return
            }
            if Self.isWhitespace(character) {
                state = .beforeAttributeName
            } else if character == UInt8(ascii: "/") {
                state = .selfClosingStartTag
            } else if character == UInt8(ascii: ">") {
                emitTag()
            } else {
                report(.missingWhitespaceBetweenAttributes)
                reconsume(in: .beforeAttributeName)
            }

        default:
            attributeValue(character)
        }
    }

    mutating func attributeValue(_ character: UInt8?) {
        guard let character else {
            report(.eofInTag)
            endOfFile()
            return
        }
        switch (state, character) {
        case (.attributeValueDoubleQuoted, UInt8(ascii: "\"")), (.attributeValueSingleQuoted, UInt8(ascii: "'")):
            state = .afterAttributeValueQuoted
            leaveValue()

        case (_, UInt8(ascii: "&")):
            returnState = state
            state = .characterReference

        case (.attributeValueUnquoted, UInt8(ascii: ">")):
            leaveValue()
            emitTag()

        case (.attributeValueUnquoted, _) where Self.isWhitespace(character):
            leaveValue()
            state = .beforeAttributeName

        case (_, 0x00):
            report(.unexpectedNullCharacter)
            value.append(contentsOf: Self.replacement)

        case (.attributeValueUnquoted, UInt8(ascii: "\"")), (.attributeValueUnquoted, UInt8(ascii: "'")),
            (.attributeValueUnquoted, UInt8(ascii: "<")), (.attributeValueUnquoted, UInt8(ascii: "=")),
            (.attributeValueUnquoted, UInt8(ascii: "`")):
            report(.unexpectedCharacterInUnquotedAttributeValue)
            value.append(character)

        default:
            value.append(character)
            takeAttributeValue()
        }
    }
}
