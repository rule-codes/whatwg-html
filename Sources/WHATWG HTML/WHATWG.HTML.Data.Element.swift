extension WHATWG.HTML.Data {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var value: WHATWG.HTML.Value.Attribute<String>

        public init(value: WHATWG.HTML.Value.Attribute<String>) {
            self.value = value

        }
    }
}

extension WHATWG.HTML.Data.Element {

    @inlinable public static var tag: String { "data" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
