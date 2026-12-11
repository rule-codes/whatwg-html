extension WHATWG.HTML.Input.Element {
    @frozen public struct Reset: Sendable, Hashable {

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public init(
            value: WHATWG.HTML.Value.Attribute<String>? = nil
        ) {
            self.value = value
        }
    }
}

extension WHATWG.HTML.Input.Element {

    public static let reset: Self = .reset()

    public static func reset(
        name: WHATWG.HTML.Name.Attribute? = nil,
        value: WHATWG.HTML.Value.Attribute<String>? = nil,
        disabled: WHATWG.HTML.Disabled.Attribute? = nil,
        form: WHATWG.HTML.Id.Attribute? = nil
    ) -> Self {
        .init(name: name, disabled: disabled, form: form, type: .reset(.init(value: value)))
    }
}
