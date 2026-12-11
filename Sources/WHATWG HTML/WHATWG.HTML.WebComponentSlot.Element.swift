extension WHATWG.HTML.WebComponentSlot {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var name: WHATWG.HTML.Name.Attribute?

        public init(name: WHATWG.HTML.Name.Attribute? = nil) {
            self.name = name

        }
    }
}

extension WHATWG.HTML.WebComponentSlot.Element {

    @inlinable public static var tag: String { "slot" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .phrasing]
    public static let content: WHATWG.HTML.Content = .init(model: .transparent)
}
