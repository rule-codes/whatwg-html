#if Render
    public import IETF_RFC_8259
    import WHATWG_HTML

    extension WHATWG.HTML.Script.Element {
        public struct Filled: WHATWG.HTML.View {
            @usableFromInline let element: WHATWG.HTML.Script.Element
            @usableFromInline let text: WHATWG.HTML.Script.Text

            @usableFromInline
            init(element: WHATWG.HTML.Script.Element, text: WHATWG.HTML.Script.Text) {
                self.element = element
                self.text = text
            }
        }

        public func callAsFunction(
            _ script: () -> WHATWG.HTML.Script.Text = { .empty }
        ) -> Filled {
            Filled(element: self, text: script())
        }

        public func callAsFunction(
            json value: IETF.RFC.`8259`.Value
        ) -> Filled {
            Filled(element: self, text: WHATWG.HTML.Script.Text(json: value))
        }
    }

    extension WHATWG.HTML.Script.Text {
        public init(json value: IETF.RFC.`8259`.Value) {
            let encoded = IETF.RFC.`8259`.Encode.encode(value)
            var lessThan = 0
            for byte in encoded where byte == 0x3C {
                lessThan += 1
            }
            let text: String
            if lessThan == 0 {
                text = String(decoding: encoded, as: UTF8.self)
            } else {
                let escape: [UInt8] = [0x5C, 0x75, 0x30, 0x30, 0x33, 0x43]
                var bytes: [UInt8] = []
                bytes.reserveCapacity(encoded.count - lessThan + lessThan * escape.count)
                for byte in encoded {
                    if byte == 0x3C {
                        bytes.append(contentsOf: escape)
                    } else {
                        bytes.append(byte)
                    }
                }
                text = String(decoding: bytes, as: UTF8.self)
            }
            do {
                self = try Self(validating: text)
            } catch {
                preconditionFailure("JSON text without a less-than sign meets the script restriction")
            }
        }
    }

    extension WHATWG.HTML.Script.Element.Filled {
        public var body: some WHATWG.HTML.View {
            WHATWG.HTML.Tag.Element(for: WHATWG.HTML.Script.Element.self) {
                if text == .empty { WHATWG.HTML.Empty() } else { WHATWG.HTML.Raw(text.description) }
            }
            .src(element.src)
            .`async`(element.`async`)
            .`defer`(element.`defer`)
            .type(element.type)
            .integrity(element.integrity)
            .referrerPolicy(element.referrerpolicy)
            .nomodule(element.nomodule)
            .fetchPriority(element.fetchpriority)
            .blocking(element.blocking)
            .crossorigin(element.crossorigin)
            .nonce(element.nonce)
            .attributionSrc(element.attributionsrc)
        }
    }

    extension WHATWG.HTML.Script.Element: WHATWG.HTML.View, Renderer.Document.View {
        public var body: some WHATWG.HTML.View {
            callAsFunction()
        }
    }

    extension WHATWG.HTML.Script.Element.Filled: Swift.Sendable {}
    extension WHATWG.HTML.Script.Element.Filled: Swift.Equatable {}
    extension WHATWG.HTML.Script.Element.Filled: Swift.Hashable {}
#endif
