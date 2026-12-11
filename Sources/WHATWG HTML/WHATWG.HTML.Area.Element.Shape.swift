extension WHATWG.HTML.Area.Element {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Shape: Sendable, Hashable {

        case rect(coords: String)

        case circle(coords: String)

        case poly(coords: String)

        case `default`
    }
}
