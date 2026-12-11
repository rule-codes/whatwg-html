extension WHATWG.HTML.Search {

    @frozen public struct Element: WHATWG.HTML.Element {

        public init() {

        }
    }
}

extension WHATWG.HTML.Search.Element {

    @inlinable public static var tag: String { "search" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .palpable]
    public static let content: WHATWG.HTML.Content = .init(model: .categories([.flow]))
}
