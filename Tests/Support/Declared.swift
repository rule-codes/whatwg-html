#if Render
    public struct Declared: W3C.CSS.Property, W3C.CSS.GlobalConvertible {
        public static var property: String { "" }
        public let name: String
        public let value: String

        public init(_ name: String, _ value: String) {
            self.name = name
            self.value = value
        }

        public static func global(_ global: W3C.CSS.Global) -> Self {
            Self("", global.description)
        }

        public var description: String {
            value
        }

        public var declaration: W3C.CSS.Declaration {
            W3C.CSS.Declaration(name: .init(name), value: value)
        }
    }

    extension WHATWG.HTML.View {
        public func inline(
            style property: String,
            _ value: String,
            atRule: WHATWG.HTML.Style.Rule.At? = nil,
            selector: WHATWG.HTML.Selector? = nil,
            pseudo: WHATWG.HTML.Pseudo? = nil
        ) -> WHATWG.HTML.Styled<Self, Declared> {
            WHATWG.HTML.Styled(
                self,
                Declared(property, value),
                atRule: atRule,
                selector: selector,
                pseudo: pseudo
            )
        }
    }
#endif
