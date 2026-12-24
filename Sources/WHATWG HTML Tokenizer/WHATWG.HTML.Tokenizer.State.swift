import WHATWG_HTML

extension WHATWG.HTML.Tokenizer {

    enum State: Sendable, Hashable {
        case data
        case rcdata
        case rawtext
        case scriptData
        case plaintext
        case tagOpen
        case endTagOpen
        case tagName
        case rcdataLessThanSign
        case rcdataEndTagOpen
        case rcdataEndTagName
        case rawtextLessThanSign
        case rawtextEndTagOpen
        case rawtextEndTagName
        case scriptDataLessThanSign
        case scriptDataEndTagOpen
        case scriptDataEndTagName
        case scriptDataEscapeStart
        case scriptDataEscapeStartDash
        case scriptDataEscaped
        case scriptDataEscapedDash
        case scriptDataEscapedDashDash
        case scriptDataEscapedLessThanSign
        case scriptDataEscapedEndTagOpen
        case scriptDataEscapedEndTagName
        case scriptDataDoubleEscapeStart
        case scriptDataDoubleEscaped
        case scriptDataDoubleEscapedDash
        case scriptDataDoubleEscapedDashDash
        case scriptDataDoubleEscapedLessThanSign
        case scriptDataDoubleEscapeEnd
        case beforeAttributeName
        case attributeName
        case afterAttributeName
        case beforeAttributeValue
        case attributeValueDoubleQuoted
        case attributeValueSingleQuoted
        case attributeValueUnquoted
        case afterAttributeValueQuoted
        case selfClosingStartTag
        case bogusComment
        case markupDeclarationOpen
        case commentStart
        case commentStartDash
        case comment
        case commentLessThanSign
        case commentLessThanSignBang
        case commentLessThanSignBangDash
        case commentLessThanSignBangDashDash
        case commentEndDash
        case commentEnd
        case commentEndBang
        case doctype
        case beforeDoctypeName
        case doctypeName
        case afterDoctypeName
        case afterDoctypePublicKeyword
        case beforeDoctypePublicIdentifier
        case doctypePublicIdentifierDoubleQuoted
        case doctypePublicIdentifierSingleQuoted
        case afterDoctypePublicIdentifier
        case betweenDoctypePublicAndSystemIdentifiers
        case afterDoctypeSystemKeyword
        case beforeDoctypeSystemIdentifier
        case doctypeSystemIdentifierDoubleQuoted
        case doctypeSystemIdentifierSingleQuoted
        case afterDoctypeSystemIdentifier
        case bogusDoctype
        case processingInstructionOpen
        case processingInstructionTarget
        case afterProcessingInstructionTarget
        case processingInstructionData
        case processingInstructionQuestionable
        case characterReference
        case namedCharacterReference
        case ambiguousAmpersand
        case numericCharacterReference
        case hexadecimalCharacterReferenceStart
        case decimalCharacterReferenceStart
        case hexadecimalCharacterReference
        case decimalCharacterReference
        case numericCharacterReferenceEnd
        case section
        case sectionBracket
        case sectionEnd
    }
}

extension WHATWG.HTML.Tokenizer.State {

    init(_ content: WHATWG.HTML.Tokenizer.Content) {
        self =
            switch content {
            case .data: .data
            case .rcdata: .rcdata
            case .rawtext: .rawtext
            case .script: .scriptData
            case .plaintext: .plaintext
            case .section: .section
            }
    }

    var startsConstruct: Bool {
        switch self {
        case .data, .rcdata, .rawtext, .scriptData, .plaintext, .section, .scriptDataEscaped, .scriptDataEscapedDash,
            .scriptDataEscapedDashDash:
            true

        default:
            false
        }
    }
}
