public import WHATWG_HTML

extension WHATWG.HTML.Event.Stream {

    @frozen public struct Event: Sendable, Hashable {

        public var type: Name?

        public var data: String?

        public var id: Identifier?

        public var retry: UInt?

        public var comments: [String]

        public init(
            type: Name? = nil,
            data: String? = nil,
            id: Identifier? = nil,
            retry: UInt? = nil,
            comments: [String] = []
        ) {
            self.type = type
            self.data = data
            self.id = id
            self.retry = retry
            self.comments = comments
        }
    }
}
