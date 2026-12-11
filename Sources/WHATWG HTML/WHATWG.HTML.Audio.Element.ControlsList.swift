extension WHATWG.HTML.Audio.Element {
    // UNFROZEN: a record of attributes; more attributes will join
    public struct ControlsList: Sendable, Hashable {

        public var nodownload: Bool

        public var nofullscreen: Bool

        public var noremoteplayback: Bool

        public init(
            nodownload: Bool = false,
            nofullscreen: Bool = false,
            noremoteplayback: Bool = false
        ) {
            self.nodownload = nodownload
            self.nofullscreen = nofullscreen
            self.noremoteplayback = noremoteplayback
        }
    }
}
