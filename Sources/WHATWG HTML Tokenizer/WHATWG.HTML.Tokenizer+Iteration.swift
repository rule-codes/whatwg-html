public import WHATWG_HTML

extension WHATWG.HTML.Tokenizer: Swift.Sequence, Swift.IteratorProtocol {

    public mutating func next() -> WHATWG.HTML.Token? {
        if taken == tokens.count {
            tokens.removeAll(keepingCapacity: true)
            taken = 0
        }
        while tokens.isEmpty, !finished {
            step()
        }
        guard taken < tokens.count else {
            range = original(input.count)..<original(input.count)
            return nil
        }
        let next = tokens[taken]
        taken += 1
        range = next.range
        start = next.start
        passed = next.seams
        return next.token
    }
}

extension WHATWG.HTML.Tokenizer {

    mutating func step() {
        if state.startsConstruct {
            mark = index
        }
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
        case .data, .rcdata, .rawtext, .scriptData, .plaintext, .section:
            textState(character)

        case .sectionBracket, .sectionEnd:
            sectionState(character)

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
