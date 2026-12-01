import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// The tag open, end tag open, tag name and self-closing start tag states
    /// (HTML 13.2.5.6 to 13.2.5.8, and 13.2.5.40).
    mutating func tagState(_ character: UInt8?) {
        switch state {
        case .tagOpen:
            tagOpen(character)

        case .endTagOpen:
            endTagOpen(character)

        case .tagName:
            guard let character else {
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
                tagName.append(contentsOf: Self.replacement)
            } else {
                tagName.append(Self.lowercased(character))
            }

        default:
            guard let character else {
                endOfFile()
                return
            }
            if character == UInt8(ascii: ">") {
                tagSelfClosing = true
                emitTag()
            } else {
                reconsume(in: .beforeAttributeName)
            }
        }
    }

    /// The tag open state (HTML 13.2.5.6).
    mutating func tagOpen(_ character: UInt8?) {
        guard let character else {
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
            emit(UInt8(ascii: "<"))
            reconsume(in: .data)
        }
    }

    /// The end tag open state (HTML 13.2.5.7).
    mutating func endTagOpen(_ character: UInt8?) {
        guard let character else {
            emit(Array("</".utf8))
            endOfFile()
            return
        }
        if Self.isAlpha(character) {
            startTag(end: true)
            reconsume(in: .tagName)
        } else if character == UInt8(ascii: ">") {
            state = .data
        } else {
            comment = []
            reconsume(in: .bogusComment)
        }
    }

    /// The attribute states (HTML 13.2.5.32 to 13.2.5.39).
    mutating func attributeState(_ character: UInt8?) {
        switch state {
        case .beforeAttributeName:
            guard let character, character != UInt8(ascii: "/"), character != UInt8(ascii: ">") else {
                reconsume(in: .afterAttributeName)
                return
            }
            if Self.isWhitespace(character) { return }
            if character == UInt8(ascii: "=") {
                startAttribute(name: [character])
                state = .attributeName
            } else {
                startAttribute()
                reconsume(in: .attributeName)
            }

        case .attributeName:
            guard let character, !Self.isWhitespace(character), character != UInt8(ascii: "/"),
                character != UInt8(ascii: ">")
            else {
                reconsume(in: .afterAttributeName)
                return
            }
            if character == UInt8(ascii: "=") {
                state = .beforeAttributeValue
            } else if character == 0x00 {
                attribute?.name.append(contentsOf: Self.replacement)
            } else {
                attribute?.name.append(Self.lowercased(character))
            }

        case .afterAttributeName:
            guard let character else {
                endOfFile()
                return
            }
            if Self.isWhitespace(character) { return }
            switch character {
            case UInt8(ascii: "/"):
                state = .selfClosingStartTag

            case UInt8(ascii: "="):
                state = .beforeAttributeValue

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

            case UInt8(ascii: "'"):
                state = .attributeValueSingleQuoted

            case UInt8(ascii: ">"):
                emitTag()

            default:
                reconsume(in: .attributeValueUnquoted)
            }

        case .afterAttributeValueQuoted:
            guard let character else {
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
                reconsume(in: .beforeAttributeName)
            }

        default:
            attributeValue(character)
        }
    }

    /// The attribute value states: double-quoted, single-quoted and unquoted
    /// (HTML 13.2.5.36 to 13.2.5.38).
    mutating func attributeValue(_ character: UInt8?) {
        guard let character else {
            endOfFile()
            return
        }
        switch (state, character) {
        case (.attributeValueDoubleQuoted, UInt8(ascii: "\"")), (.attributeValueSingleQuoted, UInt8(ascii: "'")):
            state = .afterAttributeValueQuoted

        case (_, UInt8(ascii: "&")):
            returnState = state
            state = .characterReference

        case (.attributeValueUnquoted, UInt8(ascii: ">")):
            emitTag()

        case (.attributeValueUnquoted, _) where Self.isWhitespace(character):
            state = .beforeAttributeName

        case (_, 0x00):
            attribute?.value.append(contentsOf: Self.replacement)

        default:
            attribute?.value.append(character)
        }
    }
}
