extension WHATWG.HTML.Accept {

    @frozen public struct Attribute: WHATWG.HTML.Attribute {

        private let fileTypes: [FileType]

        public init(_ fileType: FileType) { self.fileTypes = [fileType] }

        public init(_ fileTypes: [FileType]) { self.fileTypes = fileTypes }

        public init(_ fileTypes: FileType...) { self.fileTypes = fileTypes }

        public init(rawValue: String) { self.fileTypes = [FileType(rawValue)] }
    }
}

extension WHATWG.HTML.Accept.Attribute {

    @inlinable public static var attribute: String { "accept" }
}

extension WHATWG.HTML.Accept.Attribute: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) { self = .init(rawValue: value) }
}

extension WHATWG.HTML.Accept.Attribute: CustomStringConvertible {

    public var description: String {
        return self.fileTypes.map({ $0.description }).joined(separator: ", ")
    }
}

extension WHATWG.HTML.Accept.Attribute {

    public static let images: Self = "image/*"

    public static let videos: Self = "video/*"

    public static let audio: Self = "audio/*"
}

extension WHATWG.HTML.Accept.Attribute {

    public var serialized: String? { self.description }
}
