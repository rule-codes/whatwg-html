public import WHATWG_HTML

extension WHATWG.HTML {

    public struct Fault: Sendable, Hashable {

        public let name: Name?

        public let offset: Int

        package init(_ name: Name?, offset: Int) {
            self.name = name
            self.offset = offset
        }
    }
}
