#if Render
    public import WHATWG_HTML

    extension WHATWG.HTML.Style.Rule {

        public struct Context: Sendable, Hashable {

            public let enclosing: WHATWG.HTML.Style.Rule.At?

            public let selector: WHATWG.HTML.Selector?

            public let pseudo: WHATWG.HTML.Pseudo?

            public init(
                atRule: WHATWG.HTML.Style.Rule.At? = nil,
                selector: WHATWG.HTML.Selector? = nil,
                pseudo: WHATWG.HTML.Pseudo? = nil
            ) {
                self.enclosing = atRule
                self.selector = selector
                self.pseudo = pseudo
            }

            public init(media: WHATWG.HTML.Style.Rule.At.Media?) {
                self.enclosing = media
                self.selector = nil
                self.pseudo = nil
            }

            public init(pseudo: WHATWG.HTML.Pseudo?) {
                self.enclosing = nil
                self.selector = nil
                self.pseudo = pseudo
            }

            public init(selector: WHATWG.HTML.Selector?) {
                self.enclosing = nil
                self.selector = selector
                self.pseudo = nil
            }
        }
    }

    extension WHATWG.HTML.Style.Rule.Context {

        public static let `default` = Self(atRule: nil, selector: nil, pseudo: nil)

        @TaskLocal public static var current: Self = .default
    }

    extension WHATWG.HTML.Style.Rule.Context {

        public func merging(with other: Self) -> Self {
            Self(
                atRule: self.enclosing.map { $0.joined(with: other.enclosing) } ?? other.enclosing,
                selector: other.selector ?? self.selector,
                pseudo: combinePseudo(self.pseudo, other.pseudo)
            )
        }

        private func combinePseudo(_ lhs: WHATWG.HTML.Pseudo?, _ rhs: WHATWG.HTML.Pseudo?) -> WHATWG.HTML.Pseudo? {
            switch (lhs, rhs) {
            case (nil, nil): return nil
            case (let p?, nil): return p
            case (nil, let p?): return p
            case (let l?, let r?): return l + r
            }
        }
    }
#endif
