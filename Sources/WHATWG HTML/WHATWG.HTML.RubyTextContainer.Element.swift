extension WHATWG.HTML.RubyTextContainer {

    @frozen public struct Element: WHATWG.HTML.Element {

        public init() {}
    }
}

extension WHATWG.HTML.RubyTextContainer.Element {
    @inlinable public static var tag: String { "rtc" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
