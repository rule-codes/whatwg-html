extension WHATWG.HTML.TableHead {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.TableHead.Element {

    @inlinable public static var tag: String { "thead" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["tr"], categories: [.`script-supporting`])
    )
}
