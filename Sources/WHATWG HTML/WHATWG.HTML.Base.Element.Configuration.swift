extension WHATWG.HTML.Base.Element {
    @frozen public enum Configuration: Sendable, Hashable {

        case href(WHATWG.HTML.Href.Attribute)

        case target(WHATWG.HTML.Target.Attribute)

        case both(href: WHATWG.HTML.Href.Attribute, target: WHATWG.HTML.Target.Attribute)
    }
}
