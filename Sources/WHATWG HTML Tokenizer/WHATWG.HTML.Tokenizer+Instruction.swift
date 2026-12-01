import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer {

    /// The processing instruction states (HTML 13.2.5.72 to 13.2.5.76).
    mutating func instructionState(_ character: UInt8?) {
        guard let character else {
            if state == .afterProcessingInstructionTarget {
                reconsume(in: .processingInstructionData)
            } else {
                endOfFile()
            }
            return
        }
        switch state {
        case .processingInstructionOpen:
            if Self.isAlpha(character) || character == UInt8(ascii: "_") {
                reconsume(in: .processingInstructionTarget)
            } else {
                bufferToComment()
            }

        case .processingInstructionTarget:
            instructionTarget(character)

        case .afterProcessingInstructionTarget:
            if !Self.isWhitespace(character) {
                reconsume(in: .processingInstructionData)
            }

        case .processingInstructionData:
            switch character {
            case UInt8(ascii: "?"):
                state = .processingInstructionQuestionable

            case UInt8(ascii: ">"):
                emitInstruction()

            default:
                instructionData.append(character)
            }

        default:
            if character == UInt8(ascii: ">") {
                emitInstruction()
            } else {
                instructionData.append(UInt8(ascii: "?"))
                reconsume(in: .processingInstructionData)
            }
        }
    }

    /// The processing instruction target state (HTML 13.2.5.73).
    mutating func instructionTarget(_ character: UInt8) {
        if Self.isWhitespace(character) || character == UInt8(ascii: "?") || character == UInt8(ascii: ">") {
            let target = buffer.map(Self.lowercased)
            if target == Array("xml".utf8) || target == Array("xml-stylesheet".utf8) {
                bufferToComment()
            } else {
                instructionData = []
                reconsume(in: .afterProcessingInstructionTarget)
            }
        } else if Self.isAlphanumeric(character) || character == UInt8(ascii: "-") || character == UInt8(ascii: "_") {
            buffer.append(character)
        } else {
            bufferToComment()
        }
    }

    /// Converts the temporary buffer to a comment and reconsumes in the bogus comment state
    /// (HTML 13.2.5).
    mutating func bufferToComment() {
        comment = [UInt8(ascii: "?")] + buffer
        reconsume(in: .bogusComment)
    }

    /// Emits the current processing instruction token, whose target is in the temporary buffer.
    mutating func emitInstruction() {
        let instruction = WHATWG.HTML.Token.Instruction(
            target: String(decoding: buffer, as: UTF8.self),
            data: String(decoding: instructionData, as: UTF8.self)
        )
        emit(.instruction(instruction))
        state = .data
    }
}
