import Testing
import WHATWG_HTML

private func written(_ value: Any, as label: String? = nil) -> [String] {
    if let id = value as? WHATWG.HTML.Id.Attribute, label == "form" { return ["form=\(id.rawValue)"] }
    if let attribute = value as? any WHATWG.HTML.Attribute {
        guard let serialized = attribute.serialized else { return [] }
        return ["\(type(of: attribute).attribute)=\(serialized)"]
    }
    return Mirror(reflecting: value).children.flatMap { written($0.value, as: $0.label) }
}

extension WHATWG.HTML.Input.Element {
    var written: [String] { WHATWG_HTML_Tests.written(self) }
}

private let keywords: [WHATWG.HTML.Input.`Type`.Attribute] = [
    .button, .checkbox, .color, .date, .datetimeLocal, .email, .file, .hidden, .image, .month,
    .number, .password, .radio, .range, .reset, .search, .submit, .tel, .text, .time, .url, .week,
]

@Suite struct `WHATWG.HTML.Input.Element Tests` {

    @Test(.tags(.`section the-input-element`)) func `input has the categories and the content model of its section`() {
        #expect(WHATWG.HTML.Input.Element.tag == "input")
        #expect(WHATWG.HTML.Input.Element.categories == [.flow, .phrasing, .palpable])
        #expect(WHATWG.HTML.Input.Element.content.model == .nothing)
    }

    @Test(.tags(.`section the-input-element`)) func `A type keyword is written as it reads`() {
        for keyword in keywords {
            #expect(written(keyword) == ["type=\(keyword.description)"])
        }
    }
}
