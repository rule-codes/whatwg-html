import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func markupDeclarationOpen() {
        comment = []
        if lookahead("--") {
            skip(2)
            state = .commentStart
        } else if lookahead("doctype") {
            skip(7)
            state = .doctype
        } else if rest.starts(with: "[CDATA[".utf8) {
            guard sections == .forbidden else {
                skip(7)
                state = .section
                return
            }
            skip(6)
            report(.cdataInHTMLContent, at: index)
            skip(1)
            comment = Array("[CDATA[".utf8)
            state = .bogusComment
        } else {
            report(.incorrectlyOpenedComment, at: index)
            state = .bogusComment
        }
    }

    mutating func commentState(_ character: UInt8?) {
        guard let character else {
            switch state {
            case .commentLessThanSign, .commentLessThanSignBang:
                reconsume(in: .comment)

            case .commentLessThanSignBangDash:
                reconsume(in: .commentEndDash)

            case .commentLessThanSignBangDashDash:
                reconsume(in: .commentEnd)

            case .commentStart:
                reconsume(in: .comment)

            default:
                if state != .bogusComment {
                    report(.eofInComment)
                }
                emitComment()
                endOfFile()
            }
            return
        }
        switch state {
        case .bogusComment:
            bogusComment(character)

        case .commentStart, .commentStartDash:
            commentStart(character)

        case .commentLessThanSign, .commentLessThanSignBang, .commentLessThanSignBangDash,
            .commentLessThanSignBangDashDash:
            commentLessThanSign(character)

        case .commentEndDash, .commentEnd, .commentEndBang:
            commentEnd(character)

        default:
            switch character {
            case UInt8(ascii: "<"):
                comment.append(character)
                state = .commentLessThanSign

            case UInt8(ascii: "-"):
                state = .commentEndDash

            case 0x00:
                report(.unexpectedNullCharacter)
                comment.append(contentsOf: Self.replacement)

            default:
                unread()
                takeComment()
            }
        }
    }

    mutating func bogusComment(_ character: UInt8) {
        switch character {
        case UInt8(ascii: ">"):
            emitComment()
            state = .data

        case 0x00:
            report(.unexpectedNullCharacter)
            comment.append(contentsOf: Self.replacement)

        default:
            comment.append(character)
        }
    }

    mutating func commentStart(_ character: UInt8) {
        switch character {
        case UInt8(ascii: "-"):
            state = state == .commentStart ? .commentStartDash : .commentEnd

        case UInt8(ascii: ">"):
            report(.abruptClosingOfEmptyComment)
            emitComment()
            state = .data

        default:
            if state == .commentStartDash {
                comment.append(UInt8(ascii: "-"))
            }
            reconsume(in: .comment)
        }
    }

    mutating func commentLessThanSign(_ character: UInt8) {
        switch (state, character) {
        case (.commentLessThanSign, UInt8(ascii: "!")):
            comment.append(character)
            state = .commentLessThanSignBang

        case (.commentLessThanSign, UInt8(ascii: "<")):
            comment.append(character)

        case (.commentLessThanSignBang, UInt8(ascii: "-")):
            state = .commentLessThanSignBangDash

        case (.commentLessThanSignBangDash, UInt8(ascii: "-")):
            state = .commentLessThanSignBangDashDash

        case (.commentLessThanSignBangDash, _):
            reconsume(in: .commentEndDash)

        case (.commentLessThanSignBangDashDash, _):
            if character != UInt8(ascii: ">") {
                report(.nestedComment)
            }
            reconsume(in: .commentEnd)

        default:
            reconsume(in: .comment)
        }
    }

    mutating func commentEnd(_ character: UInt8) {
        switch (state, character) {
        case (.commentEndDash, UInt8(ascii: "-")):
            state = .commentEnd

        case (.commentEndDash, _):
            comment.append(UInt8(ascii: "-"))
            reconsume(in: .comment)

        case (.commentEnd, UInt8(ascii: ">")), (.commentEndBang, UInt8(ascii: ">")):
            if state == .commentEndBang {
                report(.incorrectlyClosedComment)
            }
            emitComment()
            state = .data

        case (.commentEnd, UInt8(ascii: "!")):
            state = .commentEndBang

        case (.commentEnd, UInt8(ascii: "-")):
            comment.append(character)

        case (.commentEnd, _):
            comment.append(contentsOf: "--".utf8)
            reconsume(in: .comment)

        case (.commentEndBang, UInt8(ascii: "-")):
            comment.append(contentsOf: "--!".utf8)
            state = .commentEndDash

        default:
            comment.append(contentsOf: "--!".utf8)
            reconsume(in: .comment)
        }
    }
}
