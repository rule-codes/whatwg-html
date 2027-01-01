#if Tree
    import Testing
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_Encoding
    import WHATWG_HTML
    import WHATWG_HTML_Tokenizer
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Parser Tests` {

        func html(_ text: String, scripting: WHATWG.HTML.Scripting = .disabled) -> String {
            let document = WHATWG.HTML.Parser(scripting: scripting).document(text)
            return document.tree.html(in: document.node, scripting: scripting)
        }

        func fragment(
            _ text: String,
            in name: WHATWG.DOM.Name,
            scripting: WHATWG.HTML.Scripting = .disabled
        ) throws -> String {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let context = try tree.forest.create(name, in: document)
            let fragment = try WHATWG.HTML.Parser(scripting: scripting).fragment(text, in: context, of: &tree)
            #expect(tree.forest.document(of: fragment.node) == document)
            return tree.html(in: fragment.node, scripting: scripting)
        }

        @Test(.tags(.`section the-before-html-insertion-mode`, .`section the-before-head-insertion-mode`, .`section the-after-head-insertion-mode`)) func `an empty document has html, head and body`()
        {
            #expect(html("") == "<html><head></head><body></body></html>")
        }

        @Test(.tags(.`section parsing-main-inbody`)) func `an end tag out of order moves the blocks it crosses under a copy of its element`() {
            #expect(
                html("<p>1<b>2<i>3</b>4</i>5</p>")
                    == "<html><head></head><body><p>1<b>2<i>3</i></b><i>4</i>5</p></body></html>"
            )
            #expect(
                html("<b>1<p>2</b>3</p>")
                    == "<html><head></head><body><b>1</b><p><b>2</b>3</p></body></html>"
            )
        }

        @Test(.tags(.`section parsing-main-intable`, .`section parsing-main-intabletext`, .`section creating-and-inserting-nodes`))
        func `content that a table may not hold goes in front of the table`() {
            #expect(
                html("<table>a<tr>b<td>c</td></tr><p>d</table>")
                    == "<html><head></head><body>ab<p>d</p><table><tbody><tr><td>c</td></tr></tbody></table></body></html>"
            )
        }

        @Test(.tags(.`section parsing-main-inhead`, .`section parsing-main-intemplate`, .`section the-template-element`))
        func `the content of a template is a fragment of its own in a document of its own`() throws {
            let document = WHATWG.HTML.Parser().document("<body><template><td>x</td></template>")
            let template = try #require(document.tree.forest.elements(tagged: "template", in: document.node).first)
            let contents = try #require(document.tree.contents(of: template))
            #expect(document.tree.forest.first(in: template) == nil)
            #expect(document.tree.html(in: contents) == "<td>x</td>")
            #expect(document.tree.forest.document(of: contents) != document.node)
        }

        @Test(.tags(.`section parsing-main-inbody`, .`section parsing-main-inframeset`, .`section parsing-main-afterframeset`)) func `a frameset takes the place of a body without text`() {
            #expect(
                html("<p><frameset><frame src=a></frameset><noframes>x</noframes>")
                    == #"<html><head></head><frameset><frame src="a"></frameset><noframes>x</noframes></html>"#
            )
            #expect(html("x<frameset>") == "<html><head></head><body>x</body></html>")
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section parsing-main-inforeign`)) func `names in foreign content get the spelling of their vocabulary`() {
            typealias Foreign = WHATWG.HTML.Parser.Foreign
            #expect(Foreign.element("foreignobject", in: .svg) == "foreignObject")
            #expect(Foreign.element("foreignobject", in: .mathml) == "foreignobject")
            #expect(Foreign.element("circle", in: .svg) == "circle")
            let box = Foreign.attribute(WHATWG.HTML.Token.Attribute(name: "viewbox", value: "0 0 1 1"), in: .svg)
            #expect(box == WHATWG.DOM.Attribute(WHATWG.DOM.Name(local: "viewBox"), "0 0 1 1"))
            let definition = Foreign.attribute(WHATWG.HTML.Token.Attribute(name: "definitionurl"), in: .mathml)
            #expect(definition.name.qualified == "definitionURL")
            #expect(
                html("<svg xmlns=a xmlns:xlink=b xml:lang=c xml:space=d>") == """
                    <html><head></head><body><svg xmlns="a" xmlns:xlink="b" xml:lang="c" xml:space="d"></svg></body></html>
                    """
            )
            let link = Foreign.attribute(WHATWG.HTML.Token.Attribute(name: "xlink:href"), in: .svg)
            #expect(link.name.namespace == .xlink)
        }

        @Test(.tags(.`section the-initial-insertion-mode`)) func `a doctype token gives the mode without a tree`() {
            typealias Doctype = WHATWG.HTML.Token.Doctype
            #expect(Doctype(name: "html").mode == .standard)
            #expect(Doctype(name: "html", forceQuirks: true).mode == .quirks)
        }

        @Test(
            .tags(.`section the-initial-insertion-mode`),
            arguments: [
                ("", WHATWG.DOM.Document.Mode.quirks),
                ("<!DOCTYPE html>", .standard),
                (#"<!DOCTYPE html SYSTEM "about:legacy-compat">"#, .standard),
                (#"<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN">"#, .quirks),
                (
                    #"<!DOCTYPE html PUBLIC "-//w3c//dtd html 4.01 transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">"#,
                    .limited
                ),
                (#"<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "">"#, .limited),
                (#"<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "x">"#, .limited),
                (#"<!DOCTYPE html PUBLIC "html">"#, .quirks),
                ("<!DOCTYPE svg>", .quirks),
            ]
        )
        func `the doctype decides the mode`(doctype: String, mode: WHATWG.DOM.Document.Mode) {
            let document = WHATWG.HTML.Parser().document(doctype + "<p><table>")
            guard case .document(let properties) = document.tree.forest[document.node] else {
                Issue.record("no document")
                return
            }
            #expect(properties.mode == mode)
            let isInside = document.tree.html(in: document.node).contains("<p><table>")
            #expect(isInside == (mode == .quirks))
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section parsing-main-inforeign`)) func `SVG and MathML get their names, attributes and CDATA sections`() throws {
            let text = """
                <svg viewbox="0 0 1 1" xlink:href=#a><foreignobject><p>x</p></foreignobject><![CDATA[a<b]]></svg>\
                <math definitionurl=u><mi>y</mi></math><![CDATA[z]]>
                """
            #expect(
                html(text) == """
                    <html><head></head><body><svg viewBox="0 0 1 1" xlink:href="#a"><foreignObject><p>x</p>\
                    </foreignObject>a&lt;b</svg><math definitionURL="u"><mi>y</mi></math><!--[CDATA[z]]--></body></html>
                    """
            )
            let document = WHATWG.HTML.Parser().document(text)
            let forest = document.tree.forest
            #expect(forest.elements(named: "foreignObject", in: .svg, under: document.node).count == 1)
            let svg = try #require(forest.elements(named: "svg", in: .svg, under: document.node).first)
            #expect(forest.attribute("href", in: .xlink, of: svg) == "#a")
        }

        @Test(.tags(.`section parsing-html-fragments`)) func `a fragment is parsed as the content of its context`() throws {
            let html = WHATWG.DOM.Namespace.html
            #expect(try fragment("<td>x", in: .init(local: "tr", namespace: html)) == "<td>x</td>")
            #expect(try fragment("<td>x", in: .init(local: "div", namespace: html)) == "x")
            #expect(try fragment("<b>x", in: .init(local: "title", namespace: html)) == "&lt;b&gt;x")
            #expect(try fragment("<![CDATA[x]]><g/>", in: .init(local: "svg", namespace: .svg)) == "x<g></g>")
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section the-element-pointers`)) func `a control belongs to the form that is open where it stands`() throws {
            let text = """
                <input id=a><form id=f><input id=b><p id=c><button id=d></button><input id=e form=g><img id=h form=g>\
                <template><input id=i></template></form><input id=j>
                """
            let document = WHATWG.HTML.Parser().document(text)
            let forest = document.tree.forest
            let form = try #require(forest.element(id: "f", in: document.node))
            let owned = ["b", "d", "h"].map { forest.element(id: $0, in: document.node) }
            #expect(document.forms.count == 3)
            #expect(owned.allSatisfy { control in control.flatMap { document.forms[$0] } == form })
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section parsing-html-fragments`)) func `a control in a fragment does not belong to the form around its context`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let form = try tree.forest.create(element: "form", in: document)
            let context = try tree.forest.create(element: "div", in: document)
            try tree.forest.append(context, to: form)
            let fragment = try WHATWG.HTML.Parser().fragment("<form><input></form><input>", in: context, of: &tree)
            #expect(tree.html(in: fragment.node) == "<input><input>")
            #expect(fragment.forms.isEmpty)
        }

        @Test(.tags(.`section parsing-html-fragments`, .`section other-parsing-state-flags`)) func `a fragment in noscript is text with scripting and elements without`() throws {
            let name = WHATWG.DOM.Name(local: "noscript", namespace: .html)
            #expect(try fragment("<b>x", in: name, scripting: .enabled) == "&lt;b&gt;x")
            #expect(try fragment("<b>x", in: name) == "<b>x</b>")
        }

        @Test(.tags(.`section tree-construction`, .`section parsing-html-fragments`)) func `an HTML integration point is read from the encoding of its context`() throws {
            var document = WHATWG.HTML.Parser().document(
                "<math><annotation-xml encoding=text/html></annotation-xml></math>"
            )
            let context = try #require(
                document.tree.forest.elements(named: "annotation-xml", in: .mathml, under: document.node).first
            )
            let fragment = try WHATWG.HTML.Parser().fragment("<x/>y", in: context, of: &document.tree)
            #expect(document.tree.html(in: fragment.node) == "<x>y</x>")
        }

        @Test(.tags(.`section parsing-html-fragments`)) func `a fragment needs an element as context`() {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            #expect(throws: WHATWG.DOM.Error.notSupported) {
                try WHATWG.HTML.Parser().fragment("x", in: document, of: &tree)
            }
        }

        @Test(.tags(.`section parsing-main-inbody`, .`section other-parsing-state-flags`)) func `noscript holds text with scripting and elements without`() throws {
            let text = "<body><noscript><p>x</noscript>"
            let enabled = WHATWG.HTML.Parser(scripting: .enabled).document(text)
            let disabled = WHATWG.HTML.Parser().document(text)
            #expect(enabled.tree.forest.elements(tagged: "p", in: enabled.node).isEmpty)
            #expect(disabled.tree.forest.elements(tagged: "p", in: disabled.node).count == 1)
            #expect(
                html(text, scripting: .enabled)
                    == "<html><head></head><body><noscript><p>x</noscript></body></html>"
            )
        }

        @Test(.tags(.`section parse-errors`)) func `parse errors are recorded only when asked for`() {
            let text = "<!DOCTYPE html>\r\n<p a a>&amp<div/></b>"
            #expect(WHATWG.HTML.Parser().document(text).faults.isEmpty)
            #expect(
                WHATWG.HTML.Parser(faults: .recorded).document(text).faults == [
                    .init(.duplicateAttribute, offset: 23),
                    .init(.missingSemicolonAfterCharacterReference, offset: 28),
                    .init(.nonVoidHTMLElementStartTagWithTrailingSolidus, offset: 28),
                    .init(nil, offset: 34),
                    .init(nil, offset: 38),
                ]
            )
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section the-element-pointers`)) func `a control belongs to the form that was open, also where the form does not hold it`() throws {
            let text = "<table><form><tr><td><input><input form=x><p></table><template><input></template><button>"
            let document = WHATWG.HTML.Parser().document(text)
            let forest = document.tree.forest
            let form = try #require(forest.elements(tagged: "form", in: document.node).first)
            let inputs = Array(forest.elements(tagged: "input", in: document.node))
            let button = try #require(forest.elements(tagged: "button", in: document.node).first)
            #expect(forest.first(in: form) == nil)
            #expect(document.forms == [inputs[0]: form, button: form])
        }

        @Test(.tags(.`section creating-and-inserting-nodes`, .`section parsing-html-fragments`)) func `a control in a fragment does not belong to a form outside it`() throws {
            var tree = WHATWG.HTML.Tree()
            let document = tree.forest.create(WHATWG.DOM.Document(.html))
            let form = try tree.forest.create(WHATWG.DOM.Name(local: "form", namespace: .html), in: document)
            let fragment = try WHATWG.HTML.Parser().fragment("<input><form><input>", in: form, of: &tree)
            #expect(fragment.forms.isEmpty)
        }

        @Test func `a very deep document is parsed and written`() throws {
            let depth = 20_000
            for name in ["div", "b", "span", "svg"] {
                let document = WHATWG.HTML.Parser().document(String(repeating: "<\(name)>", count: depth))
                let html = document.tree.html(in: document.node)
                #expect(html.utf8.count == 39 + depth * (2 * name.utf8.count + 5))
            }
        }
    }

    extension `WHATWG.HTML.Parser Tests` {

        func document(
            _ text: String,
            _ encoding: WHATWG.Encoding.Encoding? = nil,
            fallback: WHATWG.Encoding.Encoding = .windows1252
        ) -> (encoding: WHATWG.Encoding.Encoding?, title: String?) {
            let bytes = text.utf16.map(UInt8.init)
            let document = WHATWG.HTML.Parser().document(bytes, encoding: encoding, fallback: fallback)
            let title = document.tree.forest.elements(tagged: "title", in: document.node).first
            return (document.encoding, title.flatMap { document.tree.forest.text(of: $0) })
        }

        @Test(.tags(.`section determining-the-character-encoding`)) func `the encoding is the byte order mark's, the transport's, the declared or the fallback`() {
            let meta = "<meta charset=iso-8859-2>"
            #expect(document("\u{EF}\u{BB}\u{BF}\(meta)<title>\u{C3}\u{A9}", .windows1251) == (.utf8, "é"))
            #expect(document("\(meta)<title>\u{E9}", .windows1251) == (.windows1251, "й"))
            #expect(document("\(meta)<title>\u{E6}") == (.iso8859_2, "ć"))
            #expect(document("<title>\u{E9}") == (.windows1252, "é"))
            #expect(document("<title>\u{C3}\u{A9}", fallback: .utf8) == (.utf8, "é"))
        }

        @Test(.tags(.`section determining-the-character-encoding`)) func `an XML declaration and a pragma declare an encoding`() {
            #expect(document("<?xml version='1.0' encoding='utf-8'?><title>\u{C3}\u{A9}") == (.utf8, "é"))
            let pragma = "<meta http-equiv=Content-Type content='text/html; charset=utf-16'>"
            #expect(document("\(pragma)<title>\u{C3}\u{A9}") == (.utf8, "é"))
        }

        @Test(.tags(.`section changing-the-encoding-while-parsing`)) func `an encoding declared past the first 1024 bytes starts the parse again`() {
            let comment = "<!--\(String(repeating: "x", count: 2000))-->"
            #expect(document("<title>\u{C3}\u{A9}</title>\(comment)<meta charset=utf-8>") == (.utf8, "é"))
        }

        @Test(.tags(.`section the-input-byte-stream`, .`section determining-the-character-encoding`)) func `Japanese text is read`() {
            #expect(document("<meta charset=shift_jis><title>\u{93}\u{FA}\u{96}\u{7B}") == (.shift_jis, "日本"))
        }
    }
#endif
