extension WHATWG.HTML.TableBody {

    // UNFROZEN: an element's attributes; the standard adds attributes
    public struct Element: WHATWG.HTML.Element {

        public init(

            )
        {

        }
    }
}

extension WHATWG.HTML.TableBody.Element {

    @inlinable public static var tag: String { "tbody" }
    public static let categories: Set<WHATWG.HTML.Content.Category> = []
    public static let content: WHATWG.HTML.Content = .init(
        model: .elements(["tr"], categories: [.`script-supporting`])
    )
}
