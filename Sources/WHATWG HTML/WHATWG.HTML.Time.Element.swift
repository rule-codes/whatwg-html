extension WHATWG.HTML.Time {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var datetime: WHATWG.HTML.DateTime.Attribute?

        public init(datetime: WHATWG.HTML.DateTime.Attribute? = nil) {
            self.datetime = datetime

        }
    }
}

extension WHATWG.HTML.Time.Element {

    @inlinable public static var tag: String { "time" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
