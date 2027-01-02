import Testing
import WHATWG_HTML

enum `Decoding Tests` {}

extension `Decoding Tests` {
    @Suite struct `Decoding Test` {
        @Test(.tags(.`section decoding-images`)) func `the decoding attribute has its three keywords`() {
            #expect(WHATWG.HTML.Decoding.Attribute.attribute == "decoding")
            #expect(WHATWG.HTML.Decoding.Attribute.allCases.map(\.rawValue) == ["sync", "async", "auto"])
        }

        @Test(.tags(.`section decoding-images`)) func `an img holds every attribute the standard gives it`() {
            let image = WHATWG.HTML.Image.Element(
                src: "a.png",
                alt: "A",
                srcset: .init(value: "a.png 1x, b.png 2x"),
                sizes: .init(value: "100vw"),
                width: 640,
                height: 400,
                decoding: .async,
                loading: .lazy,
                fetchpriority: .high
            )
            #expect(image.srcset?.rawValue == "a.png 1x, b.png 2x")
            #expect(image.width?.rawValue == "640")
            #expect(image.decoding == .async)
            #expect(image.fetchpriority == .high)
        }
    }
}
