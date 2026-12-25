import Product_Macro

extension WHATWG.HTML.Script {

    // UNFROZEN: an element's attributes; the standard adds attributes
    @Memberwise
    public struct Element: WHATWG.HTML.Element {

        public var src: WHATWG.HTML.Src.Attribute?

        public var async: WHATWG.HTML.Async.Attribute?

        public var `defer`: WHATWG.HTML.Defer.Attribute?

        public var type: WHATWG.HTML.Script.`Type`.Attribute?

        public var integrity: WHATWG.HTML.Integrity.Attribute?

        public var referrerpolicy: WHATWG.HTML.ReferrerPolicy.Attribute?

        public var nomodule: WHATWG.HTML.Nomodule.Attribute?

        public var fetchpriority: WHATWG.HTML.FetchPriority.Attribute?

        public var blocking: WHATWG.HTML.Blocking.Attribute?

        public var crossorigin: WHATWG.HTML.Crossorigin.Attribute?

        public var nonce: WHATWG.HTML.Nonce.Attribute?

        public var attributionsrc: WHATWG.HTML.AttributionSrc.Attribute?
    }
}

extension WHATWG.HTML.Script.Element {

    @inlinable public static var tag: String { "script" }

    public static let categories: Set<WHATWG.HTML.Content.Category> = [
        .metadata, .flow, .phrasing, .`script-supporting`,
    ]
    public static let content: WHATWG.HTML.Content = .init(model: .text)
}

extension WHATWG.HTML.Script.Element {

    public var kind: WHATWG.HTML.Script.Kind { type?.kind ?? .classic }
}
