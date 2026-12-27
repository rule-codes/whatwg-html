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
            range = range(from: input.count, to: input.count)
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

        case .namedCharacterReference:
            namedCharacterReference()

        case .numericCharacterReferenceEnd:
            numericCharacterReferenceEnd()

        case .data, .rcdata, .rawtext, .scriptData, .plaintext, .section:
            textState(read())

        case .sectionBracket, .sectionEnd:
            sectionState(read())

        case .rcdataLessThanSign, .rawtextLessThanSign, .scriptDataLessThanSign:
            lessThanSignState(read())

        case .rcdataEndTagOpen, .rawtextEndTagOpen, .scriptDataEndTagOpen, .scriptDataEscapedEndTagOpen:
            endTagOpenState(read())

        case .rcdataEndTagName, .rawtextEndTagName, .scriptDataEndTagName, .scriptDataEscapedEndTagName:
            endTagNameState(read())

        case .scriptDataEscapeStart, .scriptDataEscapeStartDash, .scriptDataEscaped, .scriptDataEscapedDash,
            .scriptDataEscapedDashDash, .scriptDataEscapedLessThanSign:
            scriptEscapedState(read())

        case .scriptDataDoubleEscapeStart, .scriptDataDoubleEscaped, .scriptDataDoubleEscapedDash,
            .scriptDataDoubleEscapedDashDash, .scriptDataDoubleEscapedLessThanSign, .scriptDataDoubleEscapeEnd:
            scriptDoubleEscapedState(read())

        case .tagOpen, .endTagOpen, .tagName, .selfClosingStartTag:
            tagState(read())

        case .beforeAttributeName, .attributeName, .afterAttributeName, .beforeAttributeValue,
            .attributeValueDoubleQuoted, .attributeValueSingleQuoted, .attributeValueUnquoted,
            .afterAttributeValueQuoted:
            attributeState(read())

        case .bogusComment, .commentStart, .commentStartDash, .comment, .commentLessThanSign,
            .commentLessThanSignBang, .commentLessThanSignBangDash, .commentLessThanSignBangDashDash,
            .commentEndDash, .commentEnd, .commentEndBang:
            commentState(read())

        case .doctype, .beforeDoctypeName, .doctypeName, .afterDoctypeName, .bogusDoctype:
            doctypeState(read())

        case .afterDoctypePublicKeyword, .beforeDoctypePublicIdentifier, .doctypePublicIdentifierDoubleQuoted,
            .doctypePublicIdentifierSingleQuoted, .afterDoctypePublicIdentifier,
            .betweenDoctypePublicAndSystemIdentifiers, .afterDoctypeSystemKeyword, .beforeDoctypeSystemIdentifier,
            .doctypeSystemIdentifierDoubleQuoted, .doctypeSystemIdentifierSingleQuoted,
            .afterDoctypeSystemIdentifier:
            doctypeIdentifierState(read())

        case .processingInstructionOpen, .processingInstructionTarget, .afterProcessingInstructionTarget,
            .processingInstructionData, .processingInstructionQuestionable:
            instructionState(read())

        case .characterReference, .ambiguousAmpersand, .numericCharacterReference,
            .hexadecimalCharacterReferenceStart, .decimalCharacterReferenceStart, .hexadecimalCharacterReference,
            .decimalCharacterReference:
            referenceState(read())
        }
    }
}
