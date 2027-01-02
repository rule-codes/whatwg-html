public import WHATWG_HTML
internal import WHATWG_HTML_Tokenizer

extension WHATWG.HTML {
    public enum Laws {}
}

extension WHATWG.HTML.Laws {

    public static func reads<Element: WHATWG.HTML.Element>(tagOf _: Element.Type) -> Bool {
        reads("<\(Element.tag)>", as: .init(name: Element.tag))
    }

    public static func categories<Element: WHATWG.HTML.Element>(of _: Element.Type) -> Bool {
        let flow: Set<WHATWG.HTML.Content.Category> = [.sectioning, .heading, .phrasing, .embedded, .interactive]
        return (Element.categories.contains(.flow) || Element.categories.isDisjoint(with: flow))
            && (Element.categories.contains(.phrasing) || !Element.categories.contains(.embedded))
    }

    public static func content<Element: WHATWG.HTML.Element>(of _: Element.Type) -> Bool {
        (Element.content.model == .nothing || !WHATWG.HTML.Content.serializesAsVoid(Element.tag))
            && (Element.content.model == .transparent || !WHATWG.HTML.Content.isTransparent(Element.tag))
    }
}

extension WHATWG.HTML.Laws {

    public static func reads(_ attribute: some WHATWG.HTML.Attribute) -> Bool {
        let name = type(of: attribute).attribute
        let value = attribute.serialized ?? ""
        guard !value.utf8.contains(where: { $0 == 0x00 || $0 == 0x0D }) else { return true }
        return reads(
            "<a \(name)=\"\(WHATWG.HTML.Escaping.attribute.escape(value))\">",
            as: .init(name: "a", attributes: [.init(name: name, value: value)])
        )
    }

    public static func equality<Attribute: WHATWG.HTML.Attribute>(_ lhs: Attribute, _ rhs: Attribute) -> Bool {
        lhs == lhs && rhs == rhs && (lhs == rhs) == (rhs == lhs)
            && (lhs != rhs || (lhs.serialized == rhs.serialized && lhs.hashValue == rhs.hashValue))
    }

    public static func boolean<Attribute: WHATWG.HTML.BooleanAttribute>(_: Attribute.Type) -> Bool {
        let set = Attribute(rawValue: true)
        let unset = Attribute(rawValue: false)
        return set.rawValue && !unset.rawValue && set != unset
            && set.serialized != nil && set.serialized != unset.serialized
            && Set(Attribute.allCases) == [set, unset]
    }

    public static func string<Attribute: WHATWG.HTML.StringAttribute>(_: Attribute.Type, from value: String) -> Bool {
        let attribute = Attribute(value: value)
        return attribute.serialized == attribute.rawValue && Attribute(value: attribute.rawValue) == attribute
            && Attribute(rawValue: value) == attribute
    }
}

extension WHATWG.HTML.Laws {

    private static func reads(_ text: String, as tag: WHATWG.HTML.Token.Tag) -> Bool {
        var tokenizer = WHATWG.HTML.Tokenizer(text)
        tokenizer.faults = []
        return tokenizer.next() == .start(tag) && tokenizer.next() == nil && tokenizer.faults == []
    }
}
