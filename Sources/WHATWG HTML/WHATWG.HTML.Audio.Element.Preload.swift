extension WHATWG.HTML.Audio.Element {
    @frozen public enum Preload: String, Sendable {

        case none

        case metadata

        case auto
    }
}
