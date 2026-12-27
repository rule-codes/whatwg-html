#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tree

    extension Allocations {

        @Test func `a page with formatting out of order, a table and SVG is parsed`() {
            Self.record("WHATWG.HTML.Parser.document(_:)", expected: 35) {
                Benchmark.consume(
                    WHATWG.HTML.Parser().document("<b>1<i>2<p>3</b>4</i>5</p><table>6<tr><td>7</table><svg><g/></svg>")
                )
            }
        }

        @Test func `a page in bytes that names its encoding is parsed once`() {
            let bytes = Array("<meta charset=utf-8><p>x</p>".utf8)
            Self.record("WHATWG.HTML.Parser.document(_:encoding:fallback:)", expected: 60) {
                Benchmark.consume(WHATWG.HTML.Parser().document(bytes))
            }
        }

        @Test func `a fragment is parsed into the tree of its context`() throws {
            var empty = WHATWG.HTML.Tree()
            let document = empty.forest.create(WHATWG.DOM.Document(.html))
            let context = try empty.forest.create(WHATWG.DOM.Name(local: "div", namespace: .html), in: document)
            Self.record("WHATWG.HTML.Parser.fragment(_:in:of:)", expected: 23) {
                var tree = empty
                do throws(WHATWG.DOM.Error) {
                    Benchmark.consume(try WHATWG.HTML.Parser().fragment("<b>1<p>2</b>3</p>", in: context, of: &tree))
                } catch {
                    Issue.record("\(error)")
                }
            }
        }

        @Test func `a node is written with its tags`() {
            let document = WHATWG.HTML.Parser().document("<ul id=a><li>1<li>2</ul>")
            Self.record("WHATWG.HTML.Tree.html(of:scripting:)", expected: 8) {
                Benchmark.consume(document.tree.html(of: document.node))
            }
        }

        @Test func `the content of a node is written`() {
            let document = WHATWG.HTML.Parser().document("<ul id=a><li>1<li>2</ul>")
            Self.record("WHATWG.HTML.Tree.html(in:scripting:)", expected: 8) {
                Benchmark.consume(document.tree.html(in: document.node))
            }
        }
    }
#endif
