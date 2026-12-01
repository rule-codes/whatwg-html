import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// The data, RCDATA, RAWTEXT, script data and PLAINTEXT states (HTML 13.2.5.1 to 13.2.5.5).
    mutating func textState(_ character: UInt8?) {
        guard let character else {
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

        case (.data, 0x00):
            emit(character)

        case (_, 0x00):
            emit(Self.replacement)

        default:
            emit(character)
        }
    }

    /// The RCDATA, RAWTEXT and script data less-than sign states (HTML 13.2.5.9, 13.2.5.12
    /// and 13.2.5.15).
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

    /// The end tag open states of RCDATA, RAWTEXT, script data and escaped script data
    /// (HTML 13.2.5.10, 13.2.5.13, 13.2.5.16 and 13.2.5.24).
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

    /// The end tag name states of RCDATA, RAWTEXT, script data and escaped script data
    /// (HTML 13.2.5.11, 13.2.5.14, 13.2.5.17 and 13.2.5.25).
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

    /// The text state that a less-than sign, end tag open or end tag name state returns to.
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

    /// The end tag open state for the text state of the current less-than sign state.
    var endTagOpenStateOfText: State {
        switch textStateOfEndTag {
        case .rcdata: .rcdataEndTagOpen
        case .rawtext: .rawtextEndTagOpen
        case .scriptDataEscaped: .scriptDataEscapedEndTagOpen
        default: .scriptDataEndTagOpen
        }
    }

    /// The end tag name state for a text state.
    func endTagNameStateOfText(_ text: State) -> State {
        switch text {
        case .rcdata: .rcdataEndTagName
        case .rawtext: .rawtextEndTagName
        case .scriptDataEscaped: .scriptDataEscapedEndTagName
        default: .scriptDataEndTagName
        }
    }
}
