import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// The markup declaration open state (HTML 13.2.5.42). It reads ahead without consuming
    /// the current input character.
    mutating func markupDeclarationOpen() {
        comment = []
        if lookahead("--") {
            index += 2
            state = .commentStart
        } else if lookahead("doctype") {
            index += 7
            state = .doctype
        } else if lookahead("[CDATA[") && input[index..<(index + 7)].elementsEqual("[CDATA[".utf8) {
            index += 7
            comment = Array("[CDATA[".utf8)
            state = .bogusComment
        } else {
            state = .bogusComment
        }
    }

    /// The bogus comment state and the comment states (HTML 13.2.5.41 and 13.2.5.43 to 13.2.5.52).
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
                comment.append(contentsOf: Self.replacement)

            default:
                comment.append(character)
            }
        }
    }

    /// The bogus comment state (HTML 13.2.5.41).
    mutating func bogusComment(_ character: UInt8) {
        switch character {
        case UInt8(ascii: ">"):
            emitComment()
            state = .data

        case 0x00:
            comment.append(contentsOf: Self.replacement)

        default:
            comment.append(character)
        }
    }

    /// The comment start and comment start dash states (HTML 13.2.5.43 and 13.2.5.44).
    mutating func commentStart(_ character: UInt8) {
        switch character {
        case UInt8(ascii: "-"):
            state = state == .commentStart ? .commentStartDash : .commentEnd

        case UInt8(ascii: ">"):
            emitComment()
            state = .data

        default:
            if state == .commentStartDash {
                comment.append(UInt8(ascii: "-"))
            }
            reconsume(in: .comment)
        }
    }

    /// The comment less-than sign states (HTML 13.2.5.46 to 13.2.5.49).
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
            reconsume(in: .commentEnd)

        default:
            reconsume(in: .comment)
        }
    }

    /// The comment end dash, comment end and comment end bang states (HTML 13.2.5.50 to 13.2.5.52).
    mutating func commentEnd(_ character: UInt8) {
        switch (state, character) {
        case (.commentEndDash, UInt8(ascii: "-")):
            state = .commentEnd

        case (.commentEndDash, _):
            comment.append(UInt8(ascii: "-"))
            reconsume(in: .comment)

        case (.commentEnd, UInt8(ascii: ">")), (.commentEndBang, UInt8(ascii: ">")):
            emitComment()
            state = .data

        case (.commentEnd, UInt8(ascii: "!")):
            state = .commentEndBang

        case (.commentEnd, UInt8(ascii: "-")):
            comment.append(character)

        case (.commentEnd, _):
            comment.append(contentsOf: Array("--".utf8))
            reconsume(in: .comment)

        case (.commentEndBang, UInt8(ascii: "-")):
            comment.append(contentsOf: Array("--!".utf8))
            state = .commentEndDash

        default:
            comment.append(contentsOf: Array("--!".utf8))
            reconsume(in: .comment)
        }
    }
}
