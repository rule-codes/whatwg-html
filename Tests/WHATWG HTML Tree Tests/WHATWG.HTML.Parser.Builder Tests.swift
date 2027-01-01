#if Tree
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Parser.Builder Tests` {

        func body(_ text: String) -> String {
            let document = WHATWG.HTML.Parser().document("<!DOCTYPE html>" + text)
            let forest = document.tree.forest
            return forest.elements(tagged: "body", in: document.node).first.map { document.tree.html(in: $0) } ?? ""
        }

        func fragment(
            _ text: String,
            in name: String,
            _ namespace: WHATWG.DOM.Namespace? = .html
        ) throws -> (html: String, errors: [String]) {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let context = try tree.forest.create(WHATWG.DOM.Name(local: name, namespace: namespace), in: document)
            let fragment = try WHATWG.HTML.Parser(faults: .recorded).fragment(text, in: context, of: &tree)
            return (tree.html(in: fragment.node), misplaced(fragment.faults, in: text))
        }

        func errors(_ text: String) -> [String] {
            misplaced(WHATWG.HTML.Parser(faults: .recorded).document(text).faults, in: text)
        }

        func misplaced(_ faults: [WHATWG.HTML.Fault], in text: String) -> [String] {
            faults.filter { $0.name == nil }.map { fault in
                let rest = text.utf8.dropFirst(fault.offset)
                let end = rest.firstIndex(of: UInt8(ascii: ">")).map { rest.index(after: $0) } ?? rest.endIndex
                return String(Substring(rest[..<end]))
            }
        }

        @Test(
            .tags(
                .`section parse-errors`,
                .`section the-initial-insertion-mode`,
                .`section the-before-html-insertion-mode`,
                .`section the-before-head-insertion-mode`,
                .`section parsing-main-inhead`,
                .`section parsing-main-inheadnoscript`,
                .`section the-after-head-insertion-mode`,
                .`section parsing-main-intemplate`
            ),
            arguments: [
                ("<p>", ["<p>"]),
                ("<!DOCTYPE foo>", ["<!DOCTYPE foo>"]),
                ("<!DOCTYPE html><p>x", []),
                ("<!DOCTYPE html><!DOCTYPE html>", ["<!DOCTYPE html>"]),
                ("<!DOCTYPE html></p>", ["</p>"]),
                ("<!DOCTYPE html><head></p>", ["</p>"]),
                ("<!DOCTYPE html><head><head>", ["<head>"]),
                ("<!DOCTYPE html><title>x", [""]),
                ("<!DOCTYPE html><head><noscript><p></p></noscript>", ["<p>", "</noscript>"]),
                ("<!DOCTYPE html><head></head><title></title>", ["<title>"]),
                ("<!DOCTYPE html></template>", ["</template>"]),
                ("<!DOCTYPE html><head></head></template>", ["</template>"]),
                ("<!DOCTYPE html><template><p></form></template>", ["</form>"]),
                ("<!DOCTYPE html><template><p></template>", []),
                ("<!DOCTYPE html><template><b></template>", ["</template>"]),
                ("<!DOCTYPE html><template><b></b>", [""]),
                ("<!DOCTYPE html><div><template></div>", ["</div>", "", ""]),
                ("<!DOCTYPE html><html><html>", ["<html>"]),
            ] as [(String, [String])]
        )
        func `a tag that has no place in the head is an error`(text: String, expected: [String]) {
            #expect(errors(text) == expected)
        }

        @Test(
            .tags(.`section parse-errors`, .`section parsing-main-inbody`, .`section parsing-main-afterbody`, .`section the-after-after-body-insertion-mode`),
            arguments: [
                ("<body>", ["<body>"]),
                ("<frameset>", ["<frameset>"]),
                ("<h1><h2></h2>", ["<h2>"]),
                ("<h1></h2>", ["</h2>"]),
                ("<h1><b></b></h1>", []),
                ("<h1><b></h1></b>", ["</h1>", "</b>"]),
                ("<h1><p></h1>", []),
                ("<form><form></form>", ["<form>"]),
                ("<form><p></form>", []),
                ("<form><div></form></div>", ["</form>"]),
                ("</form>", ["</form>"]),
                ("<a><a></a>", ["<a>"]),
                ("<nobr>a<nobr>b</nobr>", ["<nobr>"]),
                ("<button><button></button>", ["<button>"]),
                ("<image>", ["<image>"]),
                ("<td>", ["<td>"]),
                ("</p>", ["</p>"]),
                ("</br>", ["</br>"]),
                ("</div>", ["</div>"]),
                ("<div><p></div>", []),
                ("<div><b></div></b>", ["</div>", "</b>"]),
                ("<b><i></b></i>", ["</b>", "</i>"]),
                ("<p><b></p></b>", ["</p>", "</b>"]),
                ("<b><p></b></p>", ["</b>"]),
                ("<b></body>", ["</body>"]),
                ("<b>", [""]),
                ("<p><li><dd><rt>", []),
                ("</body>x", ["x"]),
                ("</body><html>", ["<html>"]),
                ("</body><!DOCTYPE html>", ["<!DOCTYPE html>"]),
                ("</html>x", ["x"]),
                ("</html><html>", ["<html>"]),
                ("</html></body>", ["</body>"]),
            ] as [(String, [String])]
        )
        func `a tag that has no place in the body is an error`(text: String, expected: [String]) {
            #expect(errors("<!DOCTYPE html><body>" + text) == expected)
        }

        @Test(
            .tags(.`section parse-errors`, .`section parsing-main-inbody`),
            arguments: [
                ("<select><select>", ["<select>"]),
                ("<b><select></b></select></b>", ["</b>"]),
                ("<select><input>", ["<input>"]),
                ("<select><hr></select>", []),
                ("<select><b><hr></b></select>", []),
                ("<select><option><hr></select>", []),
                ("<select><option><b><hr></b></select>", ["<hr>"]),
                ("<select><optgroup><b><hr></b></select>", ["<hr>"]),
                ("<select><option><option></select>", []),
                ("<select><option><b><option></select></b>", ["<option>", "</select>", "</b>"]),
                ("<select><optgroup><option><optgroup></select>", []),
                ("<select><optgroup><b><option></b></select>", ["</b>"]),
                ("<select><optgroup><b><optgroup></b></select>", ["<optgroup>", "</b>"]),
                ("<ruby><rb><rt><rtc><rt><rp></ruby>", []),
                ("<ruby><rtc><rb></ruby>", []),
                ("<ruby><b><rt></b></ruby>", ["<rt>", "</b>"]),
                ("<ruby><b><rtc></b></ruby>", ["<rtc>", "</b>"]),
            ] as [(String, [String])]
        )
        func `a choice or a ruby text in another element is an error`(text: String, expected: [String]) {
            #expect(errors("<!DOCTYPE html><body>" + text) == expected)
        }

        @Test(
            .tags(
                .`section parse-errors`,
                .`section parsing-main-intable`,
                .`section parsing-main-incaption`,
                .`section parsing-main-intbody`,
                .`section parsing-main-intr`,
                .`section parsing-main-intd`
            ),
            arguments: [
                ("<table></table>", []),
                ("<table>x</table>", ["</table>"]),
                ("<table><b></b></table>", ["<b>", "</b>"]),
                ("<table><table></table>", ["<table>"]),
                ("<table><input type=hidden></table>", ["<input type=hidden>"]),
                ("<table><form></table>", ["<form>"]),
                ("<table></td></table>", ["</td>"]),
                ("<table><td></table>", ["<td>"]),
                ("<table><tbody><th></table>", ["<th>"]),
                ("<table><tr><td><b></b><td></table>", []),
                ("<table><tr><td><b><td></table>", ["<td>"]),
                ("<table><tr><td></tfoot></table>", ["</tfoot>"]),
                ("<table><tr></tfoot></table>", ["</tfoot>"]),
                ("<table><tr></td></table>", ["</td>"]),
                ("<table><tbody></tr></table>", ["</tr>"]),
                ("<table><caption></td></caption></table>", ["</td>"]),
                ("<table><caption></body></html></caption></table>", ["</body>", "</html>"]),
                ("<table><caption><b></caption></table>", ["</caption>"]),
                ("<b><table><tr><td></b></table></b>", ["</b>"]),
                ("<form><table><tr><td></form></table>", ["</form>", ""]),
            ] as [(String, [String])]
        )
        func `a tag that has no place in a table is an error`(text: String, expected: [String]) {
            #expect(errors("<!DOCTYPE html><body>" + text) == expected)
        }

        @Test(
            .tags(.`section parse-errors`, .`section parsing-main-inforeign`),
            arguments: [
                ("<svg></svg>", []),
                ("<svg><g></svg>", ["</svg>"]),
                ("<svg>\0</svg>", ["\0</svg>"]),
                ("<svg><!DOCTYPE html></svg>", ["<!DOCTYPE html>"]),
                ("<svg><p></p>", ["<p>"]),
                ("<svg></p>", ["</p>", "</p>"]),
            ] as [(String, [String])]
        )
        func `a tag that has no place in foreign content is an error`(text: String, expected: [String]) {
            #expect(errors("<!DOCTYPE html><body>" + text) == expected)
        }

        @Test(
            .tags(.`section parse-errors`, .`section parsing-main-inframeset`, .`section parsing-main-afterframeset`, .`section the-after-after-frameset-insertion-mode`),
            arguments: [
                ("<frameset></frameset>", []),
                ("<frameset>", [""]),
                ("<frameset>x</frameset>", ["x</frameset>"]),
                ("<frameset></frameset>x", ["x"]),
                ("<frameset></frameset></html>x", ["x"]),
                ("<frameset></frameset></html><html>", ["<html>"]),
            ] as [(String, [String])]
        )
        func `a tag that has no place in a frameset is an error`(text: String, expected: [String]) {
            #expect(errors("<!DOCTYPE html>" + text) == expected)
        }

        @Test(
            .tags(.`section parse-errors`, .`section parsing-html-fragments`),
            arguments: [
                ("</frameset><frame>", "frameset", "<frame>", ["</frameset>"]),
                ("", "frameset", "", []),
                ("<input>", "select", "", ["<input>"]),
                ("<td>x", "template", "<td>x</td>", []),
                ("<tr>x", "tbody", "<tr></tr>x", [""]),
                ("</tr><td>x", "tr", "<td>x</td>", ["</tr>"]),
                ("<tbody></tfoot><td>x", "tr", "<td>x</td>", ["<tbody>", "</tfoot>"]),
                ("</caption></body>x", "caption", "x", ["</caption>", "</body>"]),
                ("</body><!--c--><?p q?>", "html", "<head></head><body></body><!--c--><?p q?>", []),
                ("</body></html>", "html", "<head></head><body></body>", ["</html>"]),
            ] as [(String, String, String, [String])]
        )
        func `a fragment has no tag of its context`(
            text: String,
            context: String,
            html: String,
            expected: [String]
        ) throws {
            let found = try fragment(text, in: context)
            #expect(found.html == html)
            #expect(found.errors == expected)
        }

        @Test(.tags(.`section parsing-html-fragments`, .`section parsing-main-inforeign`)) func `an element of an unknown vocabulary is foreign content`() throws {
            let found = try fragment("<g a=1 />x<h>y</h>", in: "f", WHATWG.DOM.Namespace("fake"))
            #expect(found.html == "<g a=\"1\"></g>x<h>y</h>")
            #expect(found.errors.isEmpty)
        }

        @Test(.tags(.`section parsing-html-fragments`, .`section parsing-main-inforeign`)) func `an end tag in a fragment of foreign content is one error`() throws {
            let found = try fragment("</g>x", in: "g", .svg)
            #expect(found.html == "x")
            #expect(found.errors == ["</g>"])
        }

        @Test(
            .tags(.`section the-list-of-active-formatting-elements`),
            arguments: [
                ("math", "<p><b></b></p><b><math></math></b>"),
                ("svg", "<p><b></b></p><b><svg></svg></b>"),
                ("button", "<p><b></b></p><b><button></button></b>"),
                ("xmp", "<p><b></b></p><b><xmp></xmp></b>"),
                ("select", "<p><b></b></p><b><select></select></b>"),
            ] as [(String, String)]
        )
        func `an element after a paragraph is in a copy of the open formatting`(name: String, html: String) {
            #expect(body("<p><b></p><\(name)></\(name)>") == html)
        }

        @Test(
            .tags(.`section the-list-of-active-formatting-elements`),
            arguments: [
                (
                    "<p><b a=1 c=2><b c=2 a=1><b a=1 c=2><b a=1 c=2></p>x",
                    #"""
                    <p><b a="1" c="2"><b c="2" a="1"><b a="1" c="2"><b a="1" c="2"></b></b></b></b></p>\#
                    <b c="2" a="1"><b a="1" c="2"><b a="1" c="2">x</b></b></b>
                    """#
                ),
                (
                    "<p><b a=1 c=2><b a=1 c=2><b a=1 c=2><b a=1 c=3></p>x",
                    #"""
                    <p><b a="1" c="2"><b a="1" c="2"><b a="1" c="2"><b a="1" c="3"></b></b></b></b></p>\#
                    <b a="1" c="2"><b a="1" c="2"><b a="1" c="2"><b a="1" c="3">x</b></b></b></b>
                    """#
                ),
                (
                    "<p><b a=1 c=2><b a=1 c=2><b a=1 c=2><b a=1 d=2></p>x",
                    #"""
                    <p><b a="1" c="2"><b a="1" c="2"><b a="1" c="2"><b a="1" d="2"></b></b></b></b></p>\#
                    <b a="1" c="2"><b a="1" c="2"><b a="1" c="2"><b a="1" d="2">x</b></b></b></b>
                    """#
                ),
            ] as [(String, String)]
        )
        func `the fourth of the same formatting takes the place of the first`(text: String, html: String) {
            #expect(body(text) == html)
        }

        @Test(.tags(.`section parsing-main-inbody`)) func `formatting more than three elements inside the one that ends is dropped`() {
            #expect(
                body("<div><a><b><i><u><s><p></a></div>x")
                    == "<div><a><b><i><u><s></s></u></i></b></a><i><u><s><p><a></a></p></s></u></i></div><i><u><s>x</s></u></i>"
            )
        }

        @Test(.tags(.`section parsing-main-inbody`)) func `an end tag moves its element into at most eight blocks`() {
            func blocks(_ content: String, _ count: Int) -> String { String(repeating: content, count: count) }
            #expect(
                body("<b><i>\(blocks("<div>", 9))</b>\(blocks("</div>", 9))x")
                    == """
                    <b><i></i></b><i>\(blocks("<div><b></b>", 7))<div><b><div></div></b></div>\(blocks("</div>", 7))\
                    <b>x</b></i>
                    """
            )
        }

        @Test(.tags(.`section parsing-main-inbody`)) func `an end tag ends the innermost element of its name`() {
            #expect(body("<foo></foo><div></foo>x</div>") == "<foo></foo><div>x</div>")
            #expect(body("<foo>a<foo>b</foo>c</foo>d") == "<foo>a<foo>b</foo>c</foo>d")
            #expect(body("<dl><dd>a</dd>b</dl>") == "<dl><dd>a</dd>b</dl>")
            #expect(body("<dl><dt><dd></dt>b</dl>") == "<dl><dt></dt><dd>b</dd></dl>")
        }

        @Test(.tags(.`section parsing-main-inbody`, .`section the-stack-of-open-elements`)) func `an end tag reaches out of MathML that is no text`() {
            #expect(body("<foo><math></foo>x") == "<foo><math></math></foo>x")
        }

        @Test(.tags(.`section parsing-main-inbody`, .`section the-stack-of-open-elements`), arguments: ["mi", "annotation-xml"])
        func `an end tag does not reach out of a MathML text`(name: String) {
            #expect(body("<foo><math><\(name)></foo>x") == "<foo><math><\(name)>x</\(name)></math></foo>")
        }

        @Test(.tags(.`section the-list-of-active-formatting-elements`, .`section parsing-main-intemplate`, .`section parsing-main-incaption`))
        func `formatting does not enter or leave a template or a caption`() {
            #expect(body("<p><b></p><template>x</template>") == "<p><b></b></p><template>x</template>")
            #expect(body("<p></p><template><b></template>x") == "<p></p><template><b></b></template>x")
            #expect(body("<table><caption><b></caption></table>x") == "<table><caption><b></b></caption></table>x")
        }

        @Test(.tags(.`section parsing-main-incaption`, .`section parsing-main-intbody`, .`section parsing-main-intr`)) func `what an end tag in a table closes takes no more content`() {
            #expect(body("<table><caption>a</caption>b</table>") == "b<table><caption>a</caption></table>")
            #expect(
                body("<table><tbody><b></tbody><input type=hidden></table>")
                    == "<b></b><table><tbody></tbody><input type=\"hidden\"></table>"
            )
            #expect(
                body("<table><tr><b></tr><input type=hidden></table>")
                    == "<b></b><table><tbody><tr></tr><input type=\"hidden\"></tbody></table>"
            )
        }

        @Test(.tags(.`section parsing-main-intable`, .`section parsing-main-incolgroup`)) func `a column stands in the table and not in the formatting in front of it`() {
            #expect(body("<table><b><col></table>") == "<b></b><table><colgroup><col></colgroup></table>")
        }

        @Test(.tags(.`section parsing-main-intr`)) func `the end tag of a section that is not open leaves the row open`() {
            #expect(
                body("<table><tr></tfoot><td>x</table>") == "<table><tbody><tr><td>x</td></tr></tbody></table>"
            )
        }

        @Test(.tags(.`section parsing-main-intbody`, .`section parsing-main-intemplate`)) func `the end tag of a table ends a section in a template that has no table`() {
            #expect(
                body("<p></p><template><tbody><b></table><input type=hidden></template>")
                    == "<p></p><template><tbody></tbody><b></b><input type=\"hidden\"></template>"
            )
        }

        func html(_ text: String) -> String {
            let document = WHATWG.HTML.Parser().document(text)
            return document.tree.html(in: document.node)
        }

        @Test(
            .tags(.`section the-initial-insertion-mode`, .`section the-before-html-insertion-mode`, .`section the-after-after-body-insertion-mode`, .`section the-after-after-frameset-insertion-mode`)
        ) func `a comment or an instruction outside the root stands beside it`() {
            let root = "<html><head></head><body></body></html>"
            #expect(
                html("<?a b?><!--c--><!DOCTYPE html><?d e?><!--f-->\(root)<?g h?><!--i-->")
                    == "<?a b?><!--c--><!DOCTYPE html><?d e?><!--f-->\(root)<?g h?><!--i-->"
            )
            let frames = "<html><head></head><frameset></frameset></html>"
            #expect(html("\(frames)<?g h?><!--i-->") == "\(frames)<?g h?><!--i-->")
        }

        @Test(.tags(.`section parsing-main-inbody`)) func `a second html tag gives only the attributes the first lacks`() {
            #expect(html("<html a=1></body></html><html a=2 b=3>") == "<html a=\"1\" b=\"3\"><head></head><body></body></html>")
            #expect(
                html("<frameset></frameset></html><html b=3>")
                    == "<html b=\"3\"><head></head><frameset></frameset></html>"
            )
        }
    }
#endif
