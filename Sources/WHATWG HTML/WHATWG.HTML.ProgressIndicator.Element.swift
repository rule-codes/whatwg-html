extension WHATWG.HTML.ProgressIndicator {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var value: WHATWG.HTML.Value.Attribute<Float>?

        public init(
            maximum: WHATWG.HTML.Max.Attribute? = nil,
            value: WHATWG.HTML.Value.Attribute<Float>? = nil
        ) {
            self.maximum = maximum
            self.value = value

        }
    }
}

extension WHATWG.HTML.ProgressIndicator.Element {

    @inlinable public static var tag: String { "progress" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
