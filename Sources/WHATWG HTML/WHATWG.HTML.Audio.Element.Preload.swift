extension WHATWG.HTML.Audio.Element {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Preload: String, Sendable {

        case none

        case metadata

        case auto
    }
}
