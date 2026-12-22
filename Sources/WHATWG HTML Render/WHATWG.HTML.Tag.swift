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

            internal init(_ rawValue: String) {
                self.rawValue = rawValue
            }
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
            [.ascii.lessThanSign] + name.utf8.map(Byte.init(bitPattern:)) + [.ascii.greaterThanSign]
        }

        @inlinable
        public static func close(_ name: String) -> [Byte] {
            [.ascii.lessThanSign, .ascii.slant] + name.utf8.map(Byte.init(bitPattern:)) + [.ascii.greaterThanSign]
        }
    }
#endif
