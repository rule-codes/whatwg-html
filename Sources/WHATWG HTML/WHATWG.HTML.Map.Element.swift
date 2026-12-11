extension WHATWG.HTML.Map {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var name: WHATWG.HTML.Name.Attribute?

        public init(name: WHATWG.HTML.Name.Attribute? = nil) {
            self.name = name

        }
    }
}

extension WHATWG.HTML.Map.Element {

    @inlinable public static var tag: String { "map" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .transparent)
}
