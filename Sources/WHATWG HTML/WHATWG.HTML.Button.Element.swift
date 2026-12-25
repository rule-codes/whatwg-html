import Product_Macro

extension WHATWG.HTML.Button {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var type: WHATWG.HTML.Button.`Type`.Attribute?

        public var disabled: WHATWG.HTML.Disabled.Attribute?

        public var form: WHATWG.HTML.Id.Attribute?

        public var name: WHATWG.HTML.Name.Attribute?

        public var value: WHATWG.HTML.Value.Attribute<String>?

        public var autofocus: WHATWG.HTML.Autofocus.Attribute?

        public var formaction: WHATWG.HTML.FormAction.Attribute?

        public var formenctype: WHATWG.HTML.FormEncType.Attribute?

        public var formmethod: WHATWG.HTML.FormMethod.Attribute?

        public var formnovalidate: WHATWG.HTML.FormNovalidate.Attribute?

        public var formtarget: WHATWG.HTML.FormTarget.Attribute?

        public var popovertarget: WHATWG.HTML.PopoverTarget.Attribute?

        public var popovertargetaction: WHATWG.HTML.PopoverTargetAction.Attribute?
    }
}

extension WHATWG.HTML.Button.Element {

    @inlinable public static var tag: String { "button" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .flow, .phrasing, .interactive, .palpable,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.phrasing]))
}
