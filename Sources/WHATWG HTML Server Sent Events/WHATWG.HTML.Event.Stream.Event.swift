public import WHATWG_HTML_Shared

extension WHATWG.HTML.Event.Stream {

    /// One event of an event stream: the fields a client reads, and comments it ignores.
    ///
    /// A field that is nil is not written. A field that is empty is written with no value,
    /// which the standard gives a meaning: an empty `event` is the default type `message`, an
    /// empty `id` clears the last event ID, and an empty `data` is an event with empty data.
    public struct Event: Sendable, Hashable {

        /// The event type, written as the `event` field.
        public var type: Name?

        /// The event data, written as one `data` field for each of its lines.
        public var data: String?

        /// The last event ID, written as the `id` field.
        public var id: Identifier?

        /// The reconnection time in milliseconds, written as the `retry` field.
        public var retry: UInt?

        /// Comments, written before the fields as lines that start with a colon. A comment
        /// with line breaks is written as one comment line for each of its lines.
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
