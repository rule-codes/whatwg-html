import Testing
import WHATWG_HTML

enum `Rel Tests` {}

extension `Rel Tests` {
    @Suite struct `Rel Test` {
        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `Rel attribute should be rel`() {
            #expect(WHATWG.HTML.Rel.Attribute.attribute == "rel")
        }

        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `Rel convenience properties`() {
            #expect(WHATWG.HTML.Rel.Attribute.stylesheet.rawValue == "stylesheet")
            #expect(WHATWG.HTML.Rel.Attribute.icon.rawValue == "icon")
            #expect(WHATWG.HTML.Rel.Attribute.canonical.rawValue == "canonical")
            #expect(WHATWG.HTML.Rel.Attribute.external.rawValue == "external")
            #expect(WHATWG.HTML.Rel.Attribute.noopener.rawValue == "noopener")
            #expect(WHATWG.HTML.Rel.Attribute.noreferrer.rawValue == "noreferrer")
            #expect(WHATWG.HTML.Rel.Attribute.preload.rawValue == "preload")
        }

        @Test func `Rel array literal support`() {
            let rel: WHATWG.HTML.Rel.Attribute = ["external", "noopener", "noreferrer"]
            #expect(rel.rawValue == "external noopener noreferrer")
        }

        @Test(.tags(.`section links-created-by-a-and-area-elements`)) func `Rel secure external convenience`() {
            let secure: String = WHATWG.HTML.Rel.Attribute.secureExternal.rawValue
            #expect(secure == "external noopener noreferrer")
            #expect(secure.contains("external"))
            #expect(secure.contains("noopener"))
            #expect(secure.contains("noreferrer"))
        }
    }
}
