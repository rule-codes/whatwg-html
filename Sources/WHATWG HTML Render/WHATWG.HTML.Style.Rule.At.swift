#if Render
    import Renderer
    public import W3C_CSS_Media_Queries
    public import WHATWG_HTML

    extension WHATWG.HTML.Style.Rule {

        public struct At: RawRepresentable, Hashable, Sendable {

            public let media: W3C.CSS.Media?

            public let rawValue: String

            public init(rawValue: String) {
                self.media = nil
                self.rawValue = rawValue
            }

            public init(_ media: W3C.CSS.Media) {
                self.media = media
                self.rawValue = media.rawValue
            }
        }
    }

    extension WHATWG.HTML.Style.Rule.At: CustomStringConvertible {

        public var description: String { rawValue }
    }

    extension WHATWG.HTML.Style.Rule.At {

        public static func == (lhs: Self, rhs: Self) -> Bool {
            lhs.rawValue == rhs.rawValue
        }

        public func hash(into hasher: inout Hasher) {
            hasher.combine(rawValue)
        }
    }

    extension WHATWG.HTML.Style.Rule.At {
        public typealias Media = WHATWG.HTML.Style.Rule.At
    }

    extension WHATWG.HTML.Style.Rule.At {

        public func joined(with inner: WHATWG.HTML.Style.Rule.At?) -> WHATWG.HTML.Style.Rule.At {
            guard let inner else { return self }
            guard let outer = media, let nested = inner.media else { return inner }
            return WHATWG.HTML.Style.Rule.At(outer.and(nested))
        }
    }
#endif
