extension WHATWG.HTML.Content {

    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Model: Sendable, Equatable, Hashable {

        case nothing

        case text

        case categories(Set<WHATWG.HTML.Content.Category>)

        case transparent

        case elements(Set<Swift.String>, categories: Set<WHATWG.HTML.Content.Category>)
    }
}

extension WHATWG.HTML.Content.Model {

    @inlinable public static func category(_ category: WHATWG.HTML.Content.Category) -> Self {
        .categories([category])
    }

    public static let flow: Self = .category(.flow)

    public static let phrasing: Self = .category(.phrasing)

    public static let metadata: Self = .category(.metadata)
}

#if !hasFeature(Embedded)
    extension WHATWG.HTML.Content.Model: Codable {}
#endif
