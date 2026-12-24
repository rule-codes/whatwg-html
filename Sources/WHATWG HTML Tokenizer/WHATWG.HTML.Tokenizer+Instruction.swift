import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    mutating func instructionState(_ character: UInt8?) {
        guard let character else {
            if state == .afterProcessingInstructionTarget {
                reconsume(in: .processingInstructionData)
            } else {
                report(.eofInProcessingInstruction)
                endOfFile()
            }
            return
        }
        switch state {
        case .processingInstructionOpen:
            if Self.isAlpha(character) || character == UInt8(ascii: "_") {
                reconsume(in: .processingInstructionTarget)
            } else {
                report(.invalidFirstCharacterOfProcessingInstructionTarget)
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

    mutating func instructionTarget(_ character: UInt8) {
        if Self.isWhitespace(character) || character == UInt8(ascii: "?") || character == UInt8(ascii: ">") {
            let target = buffer.map(Self.lowercased)
            if target.elementsEqual("xml".utf8) || target.elementsEqual("xml-stylesheet".utf8) {
                report(.disallowedProcessingInstructionTarget)
                bufferToComment()
            } else {
                instructionData = []
                reconsume(in: .afterProcessingInstructionTarget)
            }
        } else if Self.isAlphanumeric(character) || character == UInt8(ascii: "-") || character == UInt8(ascii: "_") {
            buffer.append(character)
        } else {
            report(.invalidProcessingInstructionTarget)
            bufferToComment()
        }
    }

    mutating func bufferToComment() {
        comment = [UInt8(ascii: "?")] + buffer
        reconsume(in: .bogusComment)
    }

    mutating func emitInstruction() {
        let instruction = WHATWG.HTML.Token.Instruction(
            target: String(decoding: buffer, as: UTF8.self),
            data: String(decoding: instructionData, as: UTF8.self)
        )
        emit(.instruction(instruction))
        state = .data
    }
}
