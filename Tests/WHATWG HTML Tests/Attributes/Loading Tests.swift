import Testing
import WHATWG_HTML

enum `Loading Tests` {}

extension `Loading Tests` {
    @Suite struct `Loading Test` {
        @Test(.tags(.`section lazy-loading-attributes`)) func `Loading attribute should be loading`() {
            #expect(WHATWG.HTML.Loading.Attribute.attribute == "loading")
        }

        @Test(.tags(.`section lazy-loading-attributes`)) func `Loading convenience properties`() {
            #expect(WHATWG.HTML.Loading.Attribute.lazy.rawValue == "lazy")
            #expect(WHATWG.HTML.Loading.Attribute.eager.rawValue == "eager")
        }

        @Test(.tags(.`section lazy-loading-attributes`)) func `Loading should conform to CaseIterable`() {
            #expect(WHATWG.HTML.Loading.Attribute.allCases.count == 2)
            #expect(WHATWG.HTML.Loading.Attribute.allCases.contains(.lazy))
            #expect(WHATWG.HTML.Loading.Attribute.allCases.contains(.eager))
        }
    }
}
