#if Render
    import Renderer
    public import W3C_CSS
    public import WHATWG_HTML

    extension WHATWG.HTML.Style {

        public struct Rule: Hashable, Sendable {

            public let declaration: String

            public let enclosing: WHATWG.HTML.Style.Rule.At?

            public let selector: WHATWG.HTML.Selector?

            public let pseudo: WHATWG.HTML.Pseudo?

            public init<P: W3C.CSS.Property>(
                _ property: P,
                atRule: WHATWG.HTML.Style.Rule.At? = nil,
                selector: WHATWG.HTML.Selector? = nil,
                pseudo: WHATWG.HTML.Pseudo? = nil
            ) {
                self.declaration = property.declaration.description
                self.enclosing = atRule
                self.selector = selector
                self.pseudo = pseudo
            }

            public init(
                declaration: String,
                atRule: WHATWG.HTML.Style.Rule.At? = nil,
                selector: WHATWG.HTML.Selector? = nil,
                pseudo: WHATWG.HTML.Pseudo? = nil
            ) {
                self.declaration = declaration
                self.enclosing = atRule
                self.selector = selector
                self.pseudo = pseudo
            }
        }
    }

    extension WHATWG.HTML.Style.Rule {

        public var propertyName: String {
            if let colonIndex = declaration.firstIndex(of: ":") {
                return String(declaration[..<colonIndex])
            }
            return declaration
        }
    }

    extension WHATWG.HTML.Style.Rule: Swift.Equatable {
        public static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
            (lhs.declaration, lhs.enclosing, lhs.selector, lhs.pseudo)
                == (rhs.declaration, rhs.enclosing, rhs.selector, rhs.pseudo)
        }
    }

    extension WHATWG.HTML.Style.Rule {
        public borrowing func hash(into hasher: inout Hasher) {
            hasher.combine(declaration)
            hasher.combine(enclosing)
            hasher.combine(selector)
            hasher.combine(pseudo)
        }
    }
#endif
