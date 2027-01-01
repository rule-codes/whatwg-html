public import WHATWG_HTML

extension WHATWG.HTML.Form.Data {

    @frozen public struct File: Hashable {

        public let name: String

        public let type: String

        public let body: [UInt8]

        @inlinable public init(name: String, type: String, body: [UInt8]) {
            self.name = name
            self.type = type
            self.body = body
        }
    }
}

extension WHATWG.HTML.Form.Data.File {

    @inlinable public var size: Int { body.count }

    @inlinable public var isEmpty: Bool { body.isEmpty }
}

extension WHATWG.HTML.Form.Data.File: CustomStringConvertible {
    public var description: String {
        let size = String(self.size)
        var result = ""
        result.reserveCapacity(30 + name.utf8.count + type.utf8.count + size.utf8.count)
        result += "<File: "
        result += name
        result += ", type: "
        result += type
        result += ", size: "
        result += size
        result += " bytes>"
        return result
    }
}
