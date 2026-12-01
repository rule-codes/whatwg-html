public import WHATWG_HTML_Shared

extension WHATWG.HTML.Tokenizer: Swift.Sequence, Swift.IteratorProtocol {

    /// The next token, or nil at the end of the input.
    public mutating func next() -> WHATWG.HTML.Token? {
        while tokens.isEmpty, !finished {
            step()
        }
        return tokens.isEmpty ? nil : tokens.removeFirst()
    }
}

extension WHATWG.HTML.Tokenizer {

    /// Runs the state machine for one input character, or for one state that reads ahead.
    mutating func step() {
        switch state {
        case .markupDeclarationOpen:
            markupDeclarationOpen()
            return

        case .namedCharacterReference:
            namedCharacterReference()
            return

        case .numericCharacterReferenceEnd:
            numericCharacterReferenceEnd()
            return

        default:
            break
        }
        let character: UInt8? = index < input.count ? input[index] : nil
        index += 1
        switch state {
        case .data, .rcdata, .rawtext, .scriptData, .plaintext:
            textState(character)

        case .rcdataLessThanSign, .rawtextLessThanSign, .scriptDataLessThanSign:
            lessThanSignState(character)

        case .rcdataEndTagOpen, .rawtextEndTagOpen, .scriptDataEndTagOpen, .scriptDataEscapedEndTagOpen:
            endTagOpenState(character)

        case .rcdataEndTagName, .rawtextEndTagName, .scriptDataEndTagName, .scriptDataEscapedEndTagName:
            endTagNameState(character)

        case .scriptDataEscapeStart, .scriptDataEscapeStartDash, .scriptDataEscaped, .scriptDataEscapedDash,
            .scriptDataEscapedDashDash, .scriptDataEscapedLessThanSign:
            scriptEscapedState(character)

        case .scriptDataDoubleEscapeStart, .scriptDataDoubleEscaped, .scriptDataDoubleEscapedDash,
            .scriptDataDoubleEscapedDashDash, .scriptDataDoubleEscapedLessThanSign, .scriptDataDoubleEscapeEnd:
            scriptDoubleEscapedState(character)

        case .tagOpen, .endTagOpen, .tagName, .selfClosingStartTag:
            tagState(character)

        case .beforeAttributeName, .attributeName, .afterAttributeName, .beforeAttributeValue,
            .attributeValueDoubleQuoted, .attributeValueSingleQuoted, .attributeValueUnquoted,
            .afterAttributeValueQuoted:
            attributeState(character)

        case .bogusComment, .commentStart, .commentStartDash, .comment, .commentLessThanSign,
            .commentLessThanSignBang, .commentLessThanSignBangDash, .commentLessThanSignBangDashDash,
            .commentEndDash, .commentEnd, .commentEndBang:
            commentState(character)

        case .doctype, .beforeDoctypeName, .doctypeName, .afterDoctypeName, .bogusDoctype:
            doctypeState(character)

        case .afterDoctypePublicKeyword, .beforeDoctypePublicIdentifier, .doctypePublicIdentifierDoubleQuoted,
            .doctypePublicIdentifierSingleQuoted, .afterDoctypePublicIdentifier,
            .betweenDoctypePublicAndSystemIdentifiers, .afterDoctypeSystemKeyword, .beforeDoctypeSystemIdentifier,
            .doctypeSystemIdentifierDoubleQuoted, .doctypeSystemIdentifierSingleQuoted,
            .afterDoctypeSystemIdentifier:
            doctypeIdentifierState(character)

        case .processingInstructionOpen, .processingInstructionTarget, .afterProcessingInstructionTarget,
            .processingInstructionData, .processingInstructionQuestionable:
            instructionState(character)

        case .characterReference, .ambiguousAmpersand, .numericCharacterReference,
            .hexadecimalCharacterReferenceStart, .decimalCharacterReferenceStart, .hexadecimalCharacterReference,
            .decimalCharacterReference:
            referenceState(character)

        case .markupDeclarationOpen, .namedCharacterReference, .numericCharacterReferenceEnd:
            break
        }
    }
}
