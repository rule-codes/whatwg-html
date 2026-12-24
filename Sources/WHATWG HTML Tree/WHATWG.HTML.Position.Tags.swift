#if Tree
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Position {

        public struct Tags: Sendable, Hashable {

            public let opening: Range<Int>

            public let closing: Range<Int>?

            public let repeated: [Range<Int>]

            public let attributes: [WHATWG.HTML.Token.Attribute.Position]

            public init(
                opening: Range<Int>,
                closing: Range<Int>? = nil,
                repeated: [Range<Int>] = [],
                attributes: [WHATWG.HTML.Token.Attribute.Position]
            ) {
                self.opening = opening
                self.closing = closing
                self.repeated = repeated
                self.attributes = attributes
            }
        }
    }
#endif
