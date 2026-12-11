extension WHATWG.HTML.Exportparts.Attribute {

    @frozen public struct PartMapping: Sendable, Hashable {

        public let originalName: String

        public let exposedName: String

        public init(originalName: String, exposedName: String) {
            self.originalName = originalName
            self.exposedName = exposedName
        }
    }
}

extension WHATWG.HTML.Exportparts.Attribute.PartMapping {

    public var description: String {
        guard originalName == exposedName else {
            return "\(originalName):\(exposedName)"
        }
        return originalName
    }
}
