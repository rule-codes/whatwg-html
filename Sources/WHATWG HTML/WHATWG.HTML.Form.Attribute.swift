import Product_Macro

extension WHATWG.HTML.Form {
    // UNFROZEN: a record of attributes; more attributes will join
    @Memberwise
    public struct Attribute: Sendable, Hashable {

        public var acceptCharset: WHATWG.HTML.AcceptCharset.Attribute?

        public var action: WHATWG.HTML.FormAction.Attribute?

        public var enctype: WHATWG.HTML.FormEncType.Attribute?

        public var method: WHATWG.HTML.FormMethod.Attribute?

        public var novalidate: WHATWG.HTML.FormNovalidate.Attribute?

        public var target: WHATWG.HTML.FormTarget.Attribute?
    }
}

extension WHATWG.HTML.Form.Attribute {
    public mutating func action(_ value: WHATWG.HTML.FormAction.Attribute?) { self.action = value }

    public mutating func enctype(_ value: WHATWG.HTML.FormEncType.Attribute?) {
        self.enctype = value
    }
    public mutating func method(_ value: WHATWG.HTML.FormMethod.Attribute?) { self.method = value }
    public mutating func novalidate(_ value: WHATWG.HTML.FormNovalidate.Attribute?) {
        self.novalidate = value
    }
    public mutating func target(_ value: WHATWG.HTML.FormTarget.Attribute?) { self.target = value }
}
