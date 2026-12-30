extension WHATWG.HTML.TableFoot {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.TableFoot.Element {

    @inlinable public static var tag: String { "tfoot" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["tr"], categories: [.`script-supporting`])
    )
}
