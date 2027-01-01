import Byte
import Standard_Library_Extensions_Test_Support
import Testing
import WHATWG_HTML

enum `script Script Tests` {}

extension `script Script Tests` {
    @Suite struct `Script Text Test` {
        typealias Text = WHATWG.HTML.Script.Text

        @Test(
            .tags(.`section restrictions-for-contents-of-script-elements`),
            arguments: [
                "let a = 1 < 2",
                "if (a<b) {}",
                "a = '</scriptx>'",
                "<!-- hidden -->",
                "x <!-- y --> <script>",
                "</script",
                "-->",
            ]
        )
        func `text that meets the restriction is kept as it is`(_ text: String) throws {
            #expect(try Text(validating: text).rawValue == text)
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`), arguments: ["a = \"</script\"", "a = \"<!--\"", "a = \"<script\""])
        func `less-than signs inside literals are escaped, so the text meets the restriction`(_ text: String) throws {
            let expected = text.replacing("<", with: "\\u003C")

            #expect(Text(lessThanSignsOnlyInLiterals: text).rawValue == expected)
            #expect(Text(lessThanSignsOnlyInLiterals: [Byte](utf8: text)).rawValue == expected)
            #expect(try Text(validating: expected).rawValue == expected)
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `text without a less-than sign is kept by both ways of escaping`() {
            #expect(Text(lessThanSignsOnlyInLiterals: "a = 'é'").rawValue == "a = 'é'")
            #expect(Text(lessThanSignsOnlyInLiterals: [Byte](utf8: "a = 'é'")).rawValue == "a = 'é'")
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `an end tag in any letter case is refused`() {
            #expect(throws: Text.Error.end(at: 1)) { try Text(validating: "a</SCRIPT>b") }
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</script ") }
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</sCript/") }
        }

        @Test func `text written in the source takes values`() {
            let name = "js"
            let text: Text = "document.documentElement.classList.add(\"\(name)\")"
            #expect(text.rawValue == "document.documentElement.classList.add(\"js\")")
        }

        @Test(.hang, .tags(.`section restrictions-for-contents-of-script-elements`)) func `source text that breaks the restriction stops the program`() async {
            await #expect(processExitsWith: .failure) { _ = Text(stringLiteral: "</script>") }
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `a word cut off by the end of the text is no match`() throws {
            for text in ["<", "</", "</scrip", "<!", "<!-", "a<", "--", "\u{E9}<"] {
                #expect(try Text(validating: text).rawValue == text)
            }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!--") }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!----<script") }
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `a script opening inside a comment is refused`() {
            #expect(throws: Text.Error.opening(at: 5)) { try Text(validating: "<!-- <Script> -->") }
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `a comment that is never closed is refused`() {
            #expect(throws: Text.Error.unclosed(at: 2)) { try Text(validating: "a <!-- b") }
            #expect(throws: Text.Error.unclosed(at: 0)) { try Text(validating: "<!-->") }
        }

        @Test(.tags(.`section restrictions-for-contents-of-script-elements`)) func `a carriage return after an end tag closes the element too`() {
            #expect(throws: Text.Error.end(at: 0)) { try Text(validating: "</script\r") }
        }
    }

    @Suite struct `Script Element Test` {
        @Test(.tags(.`section the-script-element`)) func `script has the categories and the content model of its section`() {
            #expect(WHATWG.HTML.Script.Element.tag == "script")
            #expect(WHATWG.HTML.Script.Element.categories == [.metadata, .flow, .phrasing, .`script-supporting`])
            #expect(WHATWG.HTML.Script.Element.content.model == .text)
        }
    }

    @Suite struct `Script Kind Test` {
        typealias Kind = WHATWG.HTML.Script.Kind

        @Test(.tags(.`section the-script-element`)) func `the type attribute tells a data block from a script`() {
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
