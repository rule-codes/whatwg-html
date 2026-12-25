#if Tree
    public import Cardinal
    public import WHATWG_HTML

    extension WHATWG.HTML.Position {

        public struct Piece: Sendable, Hashable {

            public let range: Range<Int>

            public let count: Int

            public init(range: Range<Int>, count: Cardinal) {
                self.range = range
                self.count = Int(clamping: count)
            }
        }
    }
#endif
