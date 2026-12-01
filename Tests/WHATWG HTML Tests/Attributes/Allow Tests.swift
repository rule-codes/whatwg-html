import Testing
import WHATWG_HTML

enum `Allow Tests` {}

extension `Allow Tests` {
    @Suite struct `Allow Test` {
        @Test func `Allow attribute should be allow`() {
            #expect(WHATWG.HTML.Allow.Attribute.attribute == "allow")
        }

        @Test func `a permissions policy is written as its text`() {
            let allow: WHATWG.HTML.Allow.Attribute = "camera 'none'; fullscreen 'self'"
            #expect(String(allow) == #"allow="camera 'none'; fullscreen 'self'""#)
        }
    }
}
