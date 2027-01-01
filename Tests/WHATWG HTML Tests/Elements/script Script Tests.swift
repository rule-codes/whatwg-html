import Byte
import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `script Script Tests` {}

extension `script Script Tests` {
    @Suite struct `Script Text Test` {
        typealias Text = WHATWG.HTML.Script.Text

        @Test(arguments: [
            "let a = 1 < 2",
            "if (a<b) {}",
            "a = '</scriptx>'",
            "<!-- hidden -->",
            "x <!-- y --> <script>",
            "</script",
            "-->",
        ])
        func `text that meets the restriction is kept as it is`(_ text: String) throws {
            #expect(try Text(validating: text).rawValue == text)
        }

        @Test(arguments: ["a = \"</script\"", "a = \"<!--\"", "a = \"<script\""])
        func `less-than signs inside literals are escaped, so the text meets the restriction`(_ text: String) throws {
            let expected = text.replacing("<", with: "\\u003C")

            #expect(Text(lessThanSignsOnlyInLiterals: text).rawValue == expected)
            #expect(Text(lessThanSignsOnlyInLiterals: [Byte](utf8: text)).rawValue == expected)
            #expect(try Text(validating: expected).rawValue == expected)
        }

        @Test func `text without a less-than sign is kept by both ways of escaping`() {
            #expect(Text(lessThanSignsOnlyInLiterals: "a = 'é'").rawValue == "a = 'é'")
            #expect(Text(lessThanSignsOnlyInLiterals: [Byte](utf8: "a = 'é'")).rawValue == "a = 'é'")
        }

        @Test func `an end tag in any letter case is refused`() {
            #expect(throws: Text.Error.end(at: 1)) { try Text(validating: "a</SCRIPT>b") }
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</script ") }
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</sCript/") }
        }

        @Test func `text written in the source takes values`() {
            let name = "js"
            let text: Text = "document.documentElement.classList.add(\"\(name)\")"
            #expect(text.rawValue == "document.documentElement.classList.add(\"js\")")
        }

        @Test(.hang) func `source text that breaks the restriction stops the program`() async {
            await #expect(processExitsWith: .failure) { _ = Text(stringLiteral: "</script>") }
        }

        @Test func `a word cut off by the end of the text is no match`() throws {
            for text in ["<", "</", "</scrip", "<!", "<!-", "a<", "--", "\u{E9}<"] {
                #expect(try Text(validating: text).rawValue == text)
            }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!--") }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!----<script") }
        }

        @Test func `a script opening inside a comment is refused`() {
            #expect(throws: Text.Error.opening(at: 5)) { try Text(validating: "<!-- <Script> -->") }
        }

        @Test func `a comment that is never closed is refused`() {
            #expect(throws: Text.Error.unclosed(at: 2)) { try Text(validating: "a <!-- b") }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!-->") }
        }

        @Test func `a carriage return after an end tag closes the element too`() {
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</script\r") }
        }
    }

    @Suite struct `Script Kind Test` {
        typealias Kind = WHATWG.HTML.Script.Kind

        @Test func `the type attribute tells a data block from a script`() {
            #expect(WHATWG.HTML.Script.Element().kind == .classic)
            #expect(WHATWG.HTML.Script.Element(type: "").kind == .classic)
            #expect(WHATWG.HTML.Script.Element(type: " ").kind == .data)
            #expect(WHATWG.HTML.Script.Element(type: " Text/JavaScript ").kind == .classic)
            #expect(WHATWG.HTML.Script.Element(type: .module).kind == .module)
            #expect(WHATWG.HTML.Script.Element(type: "MODULE").kind == .module)
            #expect(WHATWG.HTML.Script.Element(type: .importmap).kind == .importmap)
            #expect(WHATWG.HTML.Script.Element(type: .speculationrules).kind == .speculationrules)
            #expect(WHATWG.HTML.Script.Element(type: "application/ld+json").kind == .data)
            #expect(WHATWG.HTML.Script.Element(type: .json).kind == .data)
            #expect(WHATWG.HTML.Script.Element(type: "text/javascript; charset=utf-8").kind == .data)
        }
    }
}
