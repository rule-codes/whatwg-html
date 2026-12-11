extension WHATWG.HTML.Output {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var `for`: WHATWG.HTML.For.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public init(
            `for`: WHATWG.HTML.For.Attribute? = nil,
            form: WHATWG.HTML.Id.Attribute? = nil,
            name: WHATWG.HTML.Name.Attribute? = nil
        ) {
            self.`for` = `for`
            self.form = form
            self.name = name

        }
    }
}

extension WHATWG.HTML.Output.Element {

    @inlinable public static var tag: String { "output" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
