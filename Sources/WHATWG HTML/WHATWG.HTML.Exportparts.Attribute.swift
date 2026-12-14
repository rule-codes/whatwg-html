extension WHATWG.HTML.Exportparts {

    @frozen public struct Attribute: WHATWG.HTML.Attribute {

        private let partMappings: [PartMapping]

        public init(_ partNames: [String]) {
            self.partMappings = partNames.map { PartMapping(originalName: $0, exposedName: $0) }
        }

        public init(_ partNames: String...) {
            self.partMappings = partNames.map { PartMapping(originalName: $0, exposedName: $0) }
        }

        public init(_ mappings: [PartMapping]) { self.partMappings = mappings }
    }
}

extension WHATWG.HTML.Exportparts.Attribute {

    @inlinable public static var attribute: String { "exportparts" }
}

extension WHATWG.HTML.Exportparts.Attribute: CustomStringConvertible {

    public var description: String {
        return self.partMappings.map { $0.description }.joined(separator: ", ")
    }
}

extension WHATWG.HTML.Exportparts.Attribute {

    public var serialized: String? { self.description }
}
