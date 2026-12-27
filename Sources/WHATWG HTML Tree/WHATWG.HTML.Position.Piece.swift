#if Tree
    public import Cardinal
    public import WHATWG_HTML

    extension WHATWG.HTML.Position {

        public struct Piece: Sendable, Hashable {

            public let range: Range<Int>

            public let count: Int

            public init(range: Range<Int>, count: Cardinal) {
                self.init(range, Int(clamping: count))
            }

            init(_ range: Range<Int>, _ count: Int) {
                self.range = range
                self.count = count
            }
        }
    }
#endif
