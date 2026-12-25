import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func textState(_ character: UInt8?) {
        guard let character else {
            if state == .section {
                report(.eofInCDATA)
            }
            endOfFile()
            return
        }
        switch (state, character) {
        case (.data, UInt8(ascii: "&")), (.rcdata, UInt8(ascii: "&")):
            returnState = state
            state = .characterReference

        case (.data, UInt8(ascii: "<")):
            state = .tagOpen

        case (.rcdata, UInt8(ascii: "<")):
            state = .rcdataLessThanSign

        case (.rawtext, UInt8(ascii: "<")):
            state = .rawtextLessThanSign

        case (.scriptData, UInt8(ascii: "<")):
            state = .scriptDataLessThanSign

        case (.section, UInt8(ascii: "]")):
            state = .sectionBracket

        case (.section, 0x00):
            emit(character)

        case (.data, 0x00):
            report(.unexpectedNullCharacter)
            emit(character)

        case (_, 0x00):
            report(.unexpectedNullCharacter)
            emit(Self.replacement)

        default:
            emit(character)
            takeText()
        }
    }

    mutating func sectionState(_ character: UInt8?) {
        switch (state, character) {
        case (.sectionBracket, UInt8(ascii: "]")):
            state = .sectionEnd

        case (.sectionBracket, _):
            emit(UInt8(ascii: "]"))
            reconsume(in: .section)

        case (_, UInt8(ascii: "]")):
            emit(UInt8(ascii: "]"))

        case (_, UInt8(ascii: ">")):
            state = .data

        default:
            emit(Array("]]".utf8))
            reconsume(in: .section)
        }
    }

    mutating func lessThanSignState(_ character: UInt8?) {
        let text = textStateOfEndTag
        if character == UInt8(ascii: "/") {
            buffer = []
            state = endTagOpenStateOfText
            return
        }
        if state == .scriptDataLessThanSign, character == UInt8(ascii: "!") {
            state = .scriptDataEscapeStart
            emit(Array("<!".utf8))
            return
        }
        emit(UInt8(ascii: "<"))
        reconsume(in: text)
    }

    mutating func endTagOpenState(_ character: UInt8?) {
        let text = textStateOfEndTag
        if let character, Self.isAlpha(character) {
            startTag(end: true)
            reconsume(in: endTagNameStateOfText(text))
            return
        }
        emit(Array("</".utf8))
        reconsume(in: text)
    }

    mutating func endTagNameState(_ character: UInt8?) {
        let text = textStateOfEndTag
        if let character {
            if Self.isWhitespace(character), isAppropriateEndTag {
                state = .beforeAttributeName
                return
            }
            if character == UInt8(ascii: "/"), isAppropriateEndTag {
                state = .selfClosingStartTag
                return
            }
            if character == UInt8(ascii: ">"), isAppropriateEndTag {
                emitTag()
                return
            }
            if Self.isAlpha(character) {
                tagName.append(Self.lowercased(character))
                buffer.append(character)
                return
            }
        }
        emit(Array("</".utf8))
        emit(buffer)
        reconsume(in: text)
    }

    var textStateOfEndTag: State {
        switch state {
        case .rcdataLessThanSign, .rcdataEndTagOpen, .rcdataEndTagName:
            .rcdata

        case .rawtextLessThanSign, .rawtextEndTagOpen, .rawtextEndTagName:
            .rawtext

        case .scriptDataEscapedLessThanSign, .scriptDataEscapedEndTagOpen, .scriptDataEscapedEndTagName:
            .scriptDataEscaped

        default:
            .scriptData
        }
    }

    var endTagOpenStateOfText: State {
        switch textStateOfEndTag {
        case .rcdata: .rcdataEndTagOpen
        case .rawtext: .rawtextEndTagOpen
        case .scriptDataEscaped: .scriptDataEscapedEndTagOpen
        default: .scriptDataEndTagOpen
        }
    }

    func endTagNameStateOfText(_ text: State) -> State {
        switch text {
        case .rcdata: .rcdataEndTagName
        case .rawtext: .rawtextEndTagName
        case .scriptDataEscaped: .scriptDataEscapedEndTagName
        default: .scriptDataEndTagName
        }
    }
}
