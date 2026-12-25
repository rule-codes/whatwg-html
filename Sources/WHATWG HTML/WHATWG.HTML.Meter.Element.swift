import Product_Macro

extension WHATWG.HTML.Meter {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var value: WHATWG.HTML.Value.Attribute<Double>

        public var minimum: WHATWG.HTML.Min.Attribute?

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var low: WHATWG.HTML.Low.Attribute?

        public var high: WHATWG.HTML.High.Attribute?

        public var optimum: WHATWG.HTML.Optimum.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?
    }
}

extension WHATWG.HTML.Meter.Element {

    @inlinable public static var tag: String { "meter" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
