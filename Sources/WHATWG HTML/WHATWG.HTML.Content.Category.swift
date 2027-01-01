extension WHATWG.HTML.Content {

    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Category: String, Sendable, Hashable, CaseIterable {

        case metadata

        case flow

        case sectioning

        case heading

        case phrasing

        case embedded

        case interactive

        case palpable

        case `script-supporting`
    }
}

#if !hasFeature(Embedded)
    extension WHATWG.HTML.Content.Category: Codable {}
#endif
