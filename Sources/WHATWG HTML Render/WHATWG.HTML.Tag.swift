#if Render
    public import Byte
    import Renderer
    public import WHATWG_HTML

    extension WHATWG.HTML {
        public static var tag: WHATWG.HTML.Tag.Type {
            WHATWG.HTML.Tag.self
        }
    }

    extension WHATWG.HTML {

        public struct Tag {

            public let rawValue: String
        }
    }

    extension WHATWG.HTML.Tag {

        @inlinable
        public static var doctype: [Byte] {
            [
                .ascii.lessThanSign, .ascii.exclamationPoint,
                .ascii.d, .ascii.o, .ascii.c, .ascii.t, .ascii.y, .ascii.p, .ascii.e,
                .ascii.space,
                .ascii.h, .ascii.t, .ascii.m, .ascii.l,
                .ascii.greaterThanSign,
            ]
        }

        @inlinable
        public static var open: [Byte] {
            [
                .ascii.lessThanSign,
                .ascii.h, .ascii.t, .ascii.m, .ascii.l,
                .ascii.greaterThanSign,
            ]
        }

        @inlinable
        public static var close: [Byte] {
            [
                .ascii.lessThanSign, .ascii.slant,
                .ascii.h, .ascii.t, .ascii.m, .ascii.l,
                .ascii.greaterThanSign,
            ]
        }

        @inlinable
        public static func open(_ name: String) -> [Byte] {
            var bytes: [Byte] = []
            bytes.reserveCapacity(name.utf8.count + 2)
            bytes.append(.ascii.lessThanSign)
            bytes.append(contentsOf: name.utf8.lazy.map(Byte.init(bitPattern:)))
            bytes.append(.ascii.greaterThanSign)
            return bytes
        }

        @inlinable
        public static func close(_ name: String) -> [Byte] {
            var bytes: [Byte] = []
            bytes.reserveCapacity(name.utf8.count + 3)
            bytes.append(.ascii.lessThanSign)
            bytes.append(.ascii.slant)
            bytes.append(contentsOf: name.utf8.lazy.map(Byte.init(bitPattern:)))
            bytes.append(.ascii.greaterThanSign)
            return bytes
        }
    }

    extension WHATWG.HTML.Tag: Swift.Sendable {}
    extension WHATWG.HTML.Tag: Swift.Equatable {}
    extension WHATWG.HTML.Tag: Swift.Hashable {}
#endif
