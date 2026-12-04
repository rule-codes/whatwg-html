import ASCII

extension [UInt8] {

    public init<T: WHATWG.HTML.BooleanAttribute>(_ attribute: T) {
        self =
            if attribute.rawValue {

                Array(T.attribute.utf8)
            } else {

                []
            }
    }
}

extension [UInt8] {

    /// The attribute written as a double-quoted attribute value, with `&`, `"`, `<` and `>`
    /// written as character references, as the HTML fragment serialization algorithm escapes them.
    public init<T: WHATWG.HTML.StringAttribute>(_ attribute: T) {
        self = []

        let value: String = attribute.rawValue
        let attributeBytes = T.attribute.utf8.count
        let valueBytes = value.utf8.count
        self.reserveCapacity(attributeBytes + 3 + valueBytes)

        self.append(contentsOf: T.attribute.utf8)
        self.append(UInt8.ascii.equalsSign)
        self.append(UInt8.ascii.dquote)
        for byte in value.utf8 {
            switch byte {
            case UInt8.ascii.ampersand: self.append(contentsOf: "&amp;".utf8)
            case UInt8.ascii.dquote: self.append(contentsOf: "&quot;".utf8)
            case UInt8.ascii.lessThanSign: self.append(contentsOf: "&lt;".utf8)
            case UInt8.ascii.greaterThanSign: self.append(contentsOf: "&gt;".utf8)
            default: self.append(byte)
            }
        }
        self.append(UInt8.ascii.dquote)
    }
}
