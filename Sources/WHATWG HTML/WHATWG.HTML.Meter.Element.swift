extension WHATWG.HTML.Meter {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public var value: WHATWG.HTML.Value.Attribute<Double>

        public var minimum: WHATWG.HTML.Min.Attribute?

        public var maximum: WHATWG.HTML.Max.Attribute?

        public var low: WHATWG.HTML.Low.Attribute?

        public var high: WHATWG.HTML.High.Attribute?

        public var optimum: WHATWG.HTML.Optimum.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public init(
            value: WHATWG.HTML.Value.Attribute<Double>,
            minimum: WHATWG.HTML.Min.Attribute? = nil,
            maximum: WHATWG.HTML.Max.Attribute? = nil,
            low: WHATWG.HTML.Low.Attribute? = nil,
            high: WHATWG.HTML.High.Attribute? = nil,
            optimum: WHATWG.HTML.Optimum.Attribute? = nil,
            form: WHATWG.HTML.Id.Attribute? = nil
        ) {
            self.value = value
            self.minimum = minimum
            self.maximum = maximum
            self.low = low
            self.high = high
            self.optimum = optimum
            self.form = form

        }
    }
}

extension WHATWG.HTML.Meter.Element {

    @inlinable public static var tag: String { "meter" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
