import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func scriptEscapedState(_ character: UInt8?) {
        switch state {
        case .scriptDataEscapeStart, .scriptDataEscapeStartDash:
            guard character == UInt8(ascii: "-") else {
                reconsume(in: .scriptData)
                return
            }
            state = state == .scriptDataEscapeStart ? .scriptDataEscapeStartDash : .scriptDataEscapedDashDash
            emit(UInt8(ascii: "-"))

        case .scriptDataEscapedLessThanSign:
            if character == UInt8(ascii: "/") {
                buffer = []
                state = .scriptDataEscapedEndTagOpen
            } else if let character, Self.isAlpha(character) {
                buffer = []
                emit(UInt8(ascii: "<"))
                reconsume(in: .scriptDataDoubleEscapeStart)
            } else {
                emit(UInt8(ascii: "<"))
                reconsume(in: .scriptDataEscaped)
            }

        default:
            guard let character else {
                report(.eofInScriptHTMLCommentLikeText)
                endOfFile()
                return
            }
            escapedCharacter(character)
        }
    }

    mutating func escapedCharacter(_ character: UInt8) {
        switch character {
        case UInt8(ascii: "-"):
            state =
                switch state {
                case .scriptDataEscaped: .scriptDataEscapedDash
                default: .scriptDataEscapedDashDash
                }
            emit(character)

        case UInt8(ascii: "<"):
            state = .scriptDataEscapedLessThanSign

        case UInt8(ascii: ">") where state == .scriptDataEscapedDashDash:
            state = .scriptData
            emit(character)

        case 0x00:
            report(.unexpectedNullCharacter)
            state = .scriptDataEscaped
            emit(Self.replacement)

        default:
            state = .scriptDataEscaped
            emit(character)
        }
    }

    mutating func scriptDoubleEscapedState(_ character: UInt8?) {
        switch state {
        case .scriptDataDoubleEscapeStart, .scriptDataDoubleEscapeEnd:
            let starting = state == .scriptDataDoubleEscapeStart
            let inner: State = starting ? .scriptDataEscaped : .scriptDataDoubleEscaped
            guard let character else {
                reconsume(in: inner)
                return
            }
            if Self.isWhitespace(character) || character == UInt8(ascii: "/") || character == UInt8(ascii: ">") {
                let isScript = buffer.elementsEqual("script".utf8)
                state =
                    switch (starting, isScript) {
                    case (true, true), (false, false): .scriptDataDoubleEscaped
                    case (true, false), (false, true): .scriptDataEscaped
                    }
                emit(character)
            } else if Self.isAlpha(character) {
                buffer.append(Self.lowercased(character))
                emit(character)
            } else {
                reconsume(in: inner)
            }

        case .scriptDataDoubleEscapedLessThanSign:
            if character == UInt8(ascii: "/") {
                buffer = []
                state = .scriptDataDoubleEscapeEnd
                emit(UInt8(ascii: "/"))
            } else {
                reconsume(in: .scriptDataDoubleEscaped)
            }

        default:
            guard let character else {
                report(.eofInScriptHTMLCommentLikeText)
                endOfFile()
                return
            }
            doubleEscapedCharacter(character)
        }
    }

    mutating func doubleEscapedCharacter(_ character: UInt8) {
        switch character {
        case UInt8(ascii: "-"):
            state =
                switch state {
                case .scriptDataDoubleEscaped: .scriptDataDoubleEscapedDash
                default: .scriptDataDoubleEscapedDashDash
                }
            emit(character)

        case UInt8(ascii: "<"):
            state = .scriptDataDoubleEscapedLessThanSign
            emit(character)

        case UInt8(ascii: ">") where state == .scriptDataDoubleEscapedDashDash:
            state = .scriptData
            emit(character)

        case 0x00:
            report(.unexpectedNullCharacter)
            state = .scriptDataDoubleEscaped
            emit(Self.replacement)

        default:
            state = .scriptDataDoubleEscaped
            emit(character)
        }
    }
}
