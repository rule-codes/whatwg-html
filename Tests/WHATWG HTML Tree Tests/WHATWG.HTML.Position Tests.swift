#if Tree
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Position Tests` {

        func parts(_ text: String) -> [String] {
            let document = WHATWG.HTML.Parser(positions: .recorded).document(text)
            let source = Array(text.utf8)
            func read(_ range: Range<Int>) -> String { String(decoding: source[range], as: UTF8.self) }
            return document.tree.forest.descendants(of: document.node).map { node in
                switch document.positions[node] {
                case .tags(let tags)?: "\(read(tags.opening)) \(tags.closing.map(read) ?? "-")"
                case .text(let pieces)?: pieces.map { read($0.range) }.joined(separator: "|")
                case .whole(let range)?: read(range)
                case nil: "-"
                }
            }
        }

        @Test func `positions are recorded only when asked for`() {
            #expect(WHATWG.HTML.Parser().document("<p a=1>x</p>").positions.isEmpty)
        }

        @Test func `each node has the part of the input it was read from and an implied node has none`() {
            #expect(
                parts("<!DOCTYPE html>\r\n<HTML><!--c--><body\nid=a><P>a&amp;b\r\n<br>c</P ></body></html>")
                    == [
                        "<!DOCTYPE html>", "<HTML> </html>", "<!--c-->", "-", "<body\nid=a> </body>", "<P> </P >",
                        "a&amp;b\r\n", "<br> -", "c",
                    ]
            )
            #expect(parts("<table><td>x</table>") == ["-", "-", "-", "<table> </table>", "-", "-", "<td> -", "x"])
        }

        @Test func `text is placed after references, line ends and dropped characters`() {
            #expect(parts("&#32;\r\n&#x20;&lt;b\0c") == ["-", "-", "-", "&lt;b|c"])
            #expect(parts("<pre>\r\na</pre>") == ["-", "-", "-", "<pre> </pre>", "a"])
            #expect(parts("<svg>a\0\0&amp;<![CDATA[b]]>c") == ["-", "-", "-", "<svg> -", "a\0\0&amp;<![CDATA[b]]>c"])
            #expect(parts("<p>&foo; &ampx") == ["-", "-", "-", "<p> -", "&foo; &ampx"])
            #expect(parts("<head> &nbsp;a") == ["-", "<head> -", " ", "-", "&nbsp;a"])
            #expect(parts("<title>a</b></title>") == ["-", "-", "<title> </title>", "a</b>", "-"])
        }

        @Test func `text does not reach into a tag that the end of the input breaks off`() {
            for (text, part) in [("&<a", "&"), ("<<s", "<"), ("&</>", "&"), ("a<<p x=1", "a<")] {
                #expect(parts(text).last == part, "\(text)")
            }
        }

        @Test func `text that tags without a node divide has a range for each piece`() {
            #expect(parts("<p>a</b>b") == ["-", "-", "-", "<p> -", "a|b"])
            #expect(
                parts("<table>a<tr>b") == ["-", "-", "-", "a|b", "<table> -", "-", "<tr> -"]
            )
        }

        @Test func `each piece of text counts the bytes it gave`() throws {
            let document = WHATWG.HTML.Parser(positions: .recorded).document("<p>&eacute;1</b>\r\n2")
            let node = try #require(
                document.tree.forest.descendants(of: document.node).first { node in
                    if case .text = document.tree.forest[node] { true } else { false }
                }
            )
            #expect(
                document.positions[node]
                    == .text([.init(range: 3..<12, count: 3), .init(range: 16..<19, count: 2)])
            )
        }

        @Test func `a copy of a formatting element has the start tag of the element it copies`() {
            #expect(parts("<b c><p>x</b>y") == ["-", "-", "-", "<b c> -", "<p> -", "<b c> </b>", "x", "y"])
            #expect(
                parts("<b><i><p></b>x")
                    == ["-", "-", "-", "<b> -", "<i> -", "<i> -", "<p> -", "<b> </b>", "x"]
            )
            #expect(parts("<p><i>x</p>y") == ["-", "-", "-", "<p> </p>", "<i> -", "x", "<i> -", "y"])
        }

        @Test func `an end tag that makes a node gives it no position`() {
            #expect(parts("<body></p></br>") == ["-", "-", "<body> -", "-", "-"])
        }

        @Test func `the end tags of a document with frames belong to their elements`() {
            #expect(parts("<html><frameset></frameset></html>") == ["<html> </html>", "-", "<frameset> </frameset>"])
        }

        @Test func `an end tag closes the element it names and none between them`() {
            #expect(
                parts("<form><div></form></div><h1></h2>")
                    == ["-", "-", "-", "<form> </form>", "<div> </div>", "<h1> -"]
            )
            #expect(
                parts("<svg><foreignObject/></SVG>") == ["-", "-", "-", "<svg> </SVG>", "<foreignObject/> -"]
            )
        }

        @Test func `an attribute has the range of its name and of its value without quotes`() throws {
            let text = "<p A  b= \"x&amp;y\" c=d a=2 e='' f=>"
            let document = WHATWG.HTML.Parser(positions: .recorded).document(text)
            let node = try #require(document.tree.forest.elements(tagged: "p", in: document.node).first)
            guard case .tags(let tags)? = document.positions[node] else {
                Issue.record("p has no tags")
                return
            }
            let source = Array(text.utf8)
            let found = tags.attributes.map { attribute in
                [attribute.name, attribute.value].map { range in
                    range.map { String(decoding: source[$0], as: UTF8.self) }
                }
            }
            #expect(found == [["A", nil], ["b", "x&amp;y"], ["c", "d"], ["e", ""], ["f", ""]])
        }

        @Test func `an element has the start tags that were repeated for it, and where each attribute stands`() throws {
            let text = "<html a=1><body><body b=2><html a=3 c>"
            let document = WHATWG.HTML.Parser(positions: .recorded).document(text)
            let root = try #require(document.tree.forest.first(in: document.node))
            let body = try #require(document.tree.forest.last(in: root))
            #expect(
                document.positions[root]
                    == .tags(
                        .init(
                            opening: 0..<10,
                            repeated: [26..<38],
                            attributes: [.init(name: 6..<7, value: 8..<9), .init(name: 36..<37, value: nil)]
                        )
                    )
            )
            #expect(
                document.positions[body]
                    == .tags(
                        .init(
                            opening: 10..<16,
                            repeated: [16..<26],
                            attributes: [.init(name: 22..<23, value: 24..<25)]
                        )
                    )
            )
        }

        @Test func `a fragment has positions of its own`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let context = try tree.forest.create(WHATWG.DOM.Name(local: "div", namespace: .html), in: document)
            let fragment = try WHATWG.HTML.Parser(positions: .recorded).fragment("a<b>c</b>", in: context, of: &tree)
            let first = try #require(tree.forest.first(in: fragment.node))
            #expect(fragment.positions[first] == .text([.init(range: 0..<1, count: 1)]))
            #expect(fragment.positions.count == 3)
        }
    }
#endif
