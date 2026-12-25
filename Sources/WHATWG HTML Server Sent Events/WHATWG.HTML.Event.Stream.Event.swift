import Product_Macro
public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    @Memberwise
    @frozen public struct Event: Sendable, Hashable {

        public var type: Name?

        public var data: String?

        public var id: Identifier?

        public var retry: UInt?

        public var comments: [String] = []
    }
}
