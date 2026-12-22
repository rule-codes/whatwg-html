#if Render
    import Renderer
    public import WHATWG_HTML

    extension WHATWG.HTML {

        public struct Selector: RawRepresentable, Hashable, Sendable, ExpressibleByStringLiteral,
            ExpressibleByStringInterpolation
        {

            public var rawValue: String

            public init(rawValue: String) {
                self.rawValue = rawValue
            }

            public init(stringLiteral value: String) {
                self.init(rawValue: value)
            }
        }
    }

    extension WHATWG.HTML.Selector {

        public func descendant(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: other.rawValue + " " + self.rawValue)
        }

        public func child(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: other.rawValue + " > " + self.rawValue)
        }

        public func adjacent(to other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: other.rawValue + " + " + self.rawValue)
        }

        public func sibling(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: other.rawValue + " ~ " + self.rawValue)
        }

        public func column(of other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: other.rawValue + " || " + self.rawValue)
        }
    }

    extension WHATWG.HTML.Selector {

        public func or(_ other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: self.rawValue + ", " + other.rawValue)
        }

        public func or(_ others: WHATWG.HTML.Selector...) -> WHATWG.HTML.Selector {
            let allSelectors = [self] + others
            return .init(rawValue: allSelectors.map({ String($0) }).joined(separator: ", "))
        }

        public func and(_ other: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            .init(rawValue: self.rawValue + other.rawValue)
        }
    }

    extension WHATWG.HTML.Selector {

        public func and(class className: String) -> WHATWG.HTML.Selector {
            self.and(.class(className))
        }

        public func and(id idName: String) -> WHATWG.HTML.Selector {
            self.and(.id(idName))
        }

        public func and(attribute name: String, equals value: String) -> WHATWG.HTML.Selector {
            self.and(.attribute(name, equals: value))
        }

        public func and(pseudo: WHATWG.HTML.Pseudo) -> WHATWG.HTML.Selector {
            .init(rawValue: self.rawValue + String(pseudo))
        }
    }

    extension WHATWG.HTML.Selector {

        public static let universal: Self = "*"

        public func namespace(_ ns: String) -> WHATWG.HTML.Selector {
            .init(rawValue: "\(ns)|\(self.rawValue)")
        }

        public static func namespace(_ ns: String, element: WHATWG.HTML.Selector) -> WHATWG.HTML.Selector {
            element.namespace(ns)
        }
    }

    extension WHATWG.HTML.Selector {

        public static func hasAttribute(_ name: String) -> Self {
            "[\(name)]"
        }

        public static func attribute(_ name: String, equals value: String) -> Self {
            "[\(name)=\"\(value)\"]"
        }

        public static func attribute(_ name: String, containsWord value: String) -> Self {
            "[\(name)~=\"\(value)\"]"
        }

        public static func attribute(_ name: String, startsWith value: String) -> Self {
            "[\(name)^=\"\(value)\"]"
        }

        public static func attribute(_ name: String, endsWith value: String) -> Self {
            "[\(name)$=\"\(value)\"]"
        }

        public static func attribute(_ name: String, contains value: String) -> Self {
            "[\(name)*=\"\(value)\"]"
        }

        public static func attribute(_ name: String, startsWithOrHyphen value: String) -> Self {
            "[\(name)|=\"\(value)\"]"
        }
    }

    extension WHATWG.HTML.Selector {

        public static func `class`(_ name: String) -> Self {
            ".\(name)"
        }

        public static func id(_ name: String) -> Self {
            "#\(name)"
        }
    }

    extension WHATWG.HTML.Selector {

        public static func input(type: String) -> Self {
            var text = ""
            text.reserveCapacity(type.utf8.count + 14)
            text.append("input[type=\"")
            text.append(type)
            text.append("\"]")
            return Self(rawValue: text)
        }

        public static func input(_ type: WHATWG.HTML.Input.`Type`.Attribute) -> Self {
            input(type: type.description)
        }
    }
#endif
