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
        var text = ""
        text.reserveCapacity(
            self.partMappings.reduce(0) { $0 &+ $1.originalName.utf8.count &+ $1.exposedName.utf8.count &+ 3 }
        )
        for (index, mapping) in self.partMappings.enumerated() {
            if index > 0 { text.append(", ") }
            text.append(mapping.originalName)
            guard mapping.originalName != mapping.exposedName else { continue }
            text.append(":")
            text.append(mapping.exposedName)
        }
        return text
    }
}

extension WHATWG.HTML.Exportparts.Attribute {

    public var serialized: String? { self.description }
}
