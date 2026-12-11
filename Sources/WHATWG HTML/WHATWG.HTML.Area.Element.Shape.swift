extension WHATWG.HTML.Area.Element {
    @frozen public enum Shape: Sendable, Hashable {

        case rect(coords: String)

        case circle(coords: String)

        case poly(coords: String)

        case `default`
    }
}
