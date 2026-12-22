#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import IETF_RFC_5646
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.View Tests` {
        @Test func `action is written on the element`() throws {
            let html = try String(tag("a") { "x" }.action(.init(value: "/a")))
            #expect(html == #"<a action="/a">x</a>"#)
        }

        @Test func `autocapitalize is written on the element`() throws {
            let html = try String(tag("a") { "x" }.autocapitalize(.init(value: "words")))
            #expect(html == #"<a autocapitalize="words">x</a>"#)
        }

        @Test func `autocorrect is written on the element`() throws {
            let html = try String(tag("a") { "x" }.autocorrect(.init(value: "off")))
            #expect(html == #"<a autocorrect="off">x</a>"#)
        }

        @Test func `autofocus property is written on the element`() throws {
            let html = try String(tag("a") { "x" }.autofocus)
            #expect(html == "<a autofocus>x</a>")
        }

        @Test func `autofocus value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.autofocus(.init()))
            #expect(html == "<a autofocus>x</a>")
        }

        @Test func `contenteditable value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.contenteditable(.false))
            #expect(html == #"<a contenteditable="false">x</a>"#)
        }

        @Test func `contenteditable property is written on the element`() throws {
            let html = try String(tag("a") { "x" }.contenteditable)
            #expect(html == #"<a contenteditable="true">x</a>"#)
        }

        @Test func `data name and value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.data("kind", "note"))
            #expect(html == #"<a data-kind="note">x</a>"#)
        }

        @Test func `data attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.data(.init(name: "kind", value: "note")))
            #expect(html == #"<a data-kind="note">x</a>"#)
        }

        @Test func `dir is written on the element`() throws {
            let html = try String(tag("a") { "x" }.dir(.init(value: "rtl")))
            #expect(html == #"<a dir="rtl">x</a>"#)
        }

        @Test func `draggable value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.draggable(.false))
            #expect(html == #"<a draggable="false">x</a>"#)
        }

        @Test func `draggable property is written on the element`() throws {
            let html = try String(tag("a") { "x" }.draggable)
            #expect(html == #"<a draggable="true">x</a>"#)
        }

        @Test func `enterkeyhint is written on the element`() throws {
            let html = try String(tag("a") { "x" }.enterkeyhint(.init(value: "send")))
            #expect(html == #"<a enterkeyhint="send">x</a>"#)
        }

        @Test func `exportparts list is written on the element`() throws {
            let html = try String(tag("a") { "x" }.exportparts(["a", "b"]))
            #expect(html == #"<a exportparts="a, b">x</a>"#)
        }

        @Test func `exportparts names is written on the element`() throws {
            let html = try String(tag("a") { "x" }.exportparts("a", "b"))
            #expect(html == #"<a exportparts="a, b">x</a>"#)
        }

        @Test func `exportparts mappings is written on the element`() throws {
            let html = try String(tag("a") { "x" }.exportparts([.init(originalName: "a", exposedName: "b")]))
            #expect(html == #"<a exportparts="a:b">x</a>"#)
        }

        @Test func `exportparts attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.exportparts(.init("a", "b")))
            #expect(html == #"<a exportparts="a, b">x</a>"#)
        }

        @Test func `hidden value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.hidden(.init(value: "hidden")))
            #expect(html == "<a hidden>x</a>")
        }

        @Test func `hidden is written on the element`() throws {
            let html = try String(tag("a") { "x" }.hidden())
            #expect(html == "<a hidden>x</a>")
        }

        @Test func `id text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.id("n"))
            #expect(html == #"<a id="n">x</a>"#)
        }

        @Test func `id attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.id(WHATWG.HTML.Id.Attribute(value: "n")))
            #expect(html == #"<a id="n">x</a>"#)
        }

        @Test func `inert is written on the element`() throws {
            let html = try String(tag("a") { "x" }.inert)
            #expect(html == "<a inert>x</a>")
        }

        @Test func `inputmode is written on the element`() throws {
            let html = try String(tag("a") { "x" }.inputmode(.init(value: "numeric")))
            #expect(html == #"<a inputmode="numeric">x</a>"#)
        }

        @Test func `is text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.`is`("my-link"))
            #expect(html == #"<a is="my-link">x</a>"#)
        }

        @Test func `is attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.`is`(WHATWG.HTML.Is.Attribute("my-link")))
            #expect(html == #"<a is="my-link">x</a>"#)
        }

        @Test func `itemid text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemid("urn:a"))
            #expect(html == #"<a itemid="urn:a">x</a>"#)
        }

        @Test func `itemid attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemid(WHATWG.HTML.Itemid.Attribute(value: "urn:a")))
            #expect(html == #"<a itemid="urn:a">x</a>"#)
        }

        @Test func `itemprop text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemprop("name"))
            #expect(html == #"<a itemprop="name">x</a>"#)
        }

        @Test func `itemprop list is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemprop(["name", "url"]))
            #expect(html == #"<a itemprop="name url">x</a>"#)
        }

        @Test func `itemprop names is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemprop("name", "url"))
            #expect(html == #"<a itemprop="name url">x</a>"#)
        }

        @Test func `itemprop attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemprop(WHATWG.HTML.Itemprop.Attribute(value: "name")))
            #expect(html == #"<a itemprop="name">x</a>"#)
        }

        @Test func `itemref text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemref("a"))
            #expect(html == #"<a itemref="a">x</a>"#)
        }

        @Test func `itemref list is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemref(["a", "b"]))
            #expect(html == #"<a itemref="a b">x</a>"#)
        }

        @Test func `itemref names is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemref("a", "b"))
            #expect(html == #"<a itemref="a b">x</a>"#)
        }

        @Test func `itemref attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemref(WHATWG.HTML.Itemref.Attribute(value: "a")))
            #expect(html == #"<a itemref="a">x</a>"#)
        }

        @Test func `itemscope property is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemscope)
            #expect(html == "<a itemscope>x</a>")
        }

        @Test func `itemscope value is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemscope(.init()))
            #expect(html == "<a itemscope>x</a>")
        }

        @Test func `itemtype text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemtype("urn:a"))
            #expect(html == #"<a itemtype="urn:a">x</a>"#)
        }

        @Test func `itemtype list is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemtype(["urn:a", "urn:b"]))
            #expect(html == #"<a itemtype="urn:a urn:b">x</a>"#)
        }

        @Test func `itemtype names is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemtype("urn:a", "urn:b"))
            #expect(html == #"<a itemtype="urn:a urn:b">x</a>"#)
        }

        @Test func `itemtype attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemtype(WHATWG.HTML.Itemtype.Attribute(value: "urn:a")))
            #expect(html == #"<a itemtype="urn:a">x</a>"#)
        }

        @Test func `itemtype of schema.org is written on the element`() throws {
            let html = try String(tag("a") { "x" }.itemtype(schemaOrg: "Book"))
            #expect(html == #"<a itemtype="https://schema.org/Book">x</a>"#)
        }

        @Test func `lang tag is written on the element`() throws {
            let html = try String(tag("a") { "x" }.lang(try IETF.RFC.`5646`.Tag("en")))
            #expect(html == #"<a lang="en">x</a>"#)
        }

        @Test func `lang attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.lang(WHATWG.HTML.Lang.Attribute(value: "en")))
            #expect(html == #"<a lang="en">x</a>"#)
        }

        @Test func `nonce is written on the element`() throws {
            let html = try String(tag("a") { "x" }.nonce(.init(value: "abc")))
            #expect(html == #"<a nonce="abc">x</a>"#)
        }

        @Test func `part text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.part("a"))
            #expect(html == #"<a part="a">x</a>"#)
        }

        @Test func `part list is written on the element`() throws {
            let html = try String(tag("a") { "x" }.part(["a", "b"]))
            #expect(html == #"<a part="a b">x</a>"#)
        }

        @Test func `part names is written on the element`() throws {
            let html = try String(tag("a") { "x" }.part("a", "b"))
            #expect(html == #"<a part="a b">x</a>"#)
        }

        @Test func `part attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.part(WHATWG.HTML.Part.Attribute(value: "a")))
            #expect(html == #"<a part="a">x</a>"#)
        }

        @Test func `popover is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popover())
            #expect(html == "<a popover>x</a>")
        }

        @Test func `popover type is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popover(WHATWG.HTML.Popover.Attribute(value: "manual")))
            #expect(html == #"<a popover="manual">x</a>"#)
        }

        @Test func `popover text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popover("manual"))
            #expect(html == #"<a popover="manual">x</a>"#)
        }

        @Test func `popovertarget text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popovertarget("menu"))
            #expect(html == #"<a popovertarget="menu">x</a>"#)
        }

        @Test func `popovertarget attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popovertarget(WHATWG.HTML.PopoverTarget.Attribute(value: "menu")))
            #expect(html == #"<a popovertarget="menu">x</a>"#)
        }

        @Test func `popovertargetaction is written on the element`() throws {
            let html = try String(tag("a") { "x" }.popovertargetaction(.init(value: "show")))
            #expect(html == #"<a popovertargetaction="show">x</a>"#)
        }

        @Test func `slot text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.slot("n"))
            #expect(html == #"<a slot="n">x</a>"#)
        }

        @Test func `slot attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.slot(WHATWG.HTML.Slot.Attribute(value: "n")))
            #expect(html == #"<a slot="n">x</a>"#)
        }

        @Test func `style is written on the element`() throws {
            let html = try String(tag("a") { "x" }.style(WHATWG.HTML.Style.Attribute(value: "color: red")))
            #expect(html == #"<a style="color: red">x</a>"#)
        }

        @Test func `tabindex number is written on the element`() throws {
            let html = try String(tag("a") { "x" }.tabindex(3))
            #expect(html == #"<a tabindex="3">x</a>"#)
        }

        @Test func `tabindex attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.tabindex(WHATWG.HTML.Tabindex.Attribute(2)))
            #expect(html == #"<a tabindex="2">x</a>"#)
        }

        @Test func `notTabbable is written on the element`() throws {
            let html = try String(tag("a") { "x" }.notTabbable())
            #expect(html == #"<a tabindex="-1">x</a>"#)
        }

        @Test func `tabbableInDocumentOrder is written on the element`() throws {
            let html = try String(tag("a") { "x" }.tabbableInDocumentOrder())
            #expect(html == #"<a tabindex="0">x</a>"#)
        }

        @Test func `title text is written on the element`() throws {
            let html = try String(tag("a") { "x" }.title("t"))
            #expect(html == #"<a title="t">x</a>"#)
        }

        @Test func `title list of lines is written on the element`() throws {
            let html = try String(tag("a") { "x" }.title(lines: ["one", "two"]))
            #expect(html == #"<a title="one\#ntwo">x</a>"#)
        }

        @Test func `title lines is written on the element`() throws {
            let html = try String(tag("a") { "x" }.title(lines: "one", "two"))
            #expect(html == #"<a title="one\#ntwo">x</a>"#)
        }

        @Test func `title attribute is written on the element`() throws {
            let html = try String(tag("a") { "x" }.title(WHATWG.HTML.Title.Attribute(value: "t")))
            #expect(html == #"<a title="t">x</a>"#)
        }

        @Test func `noTitle is written on the element`() throws {
            let html = try String(tag("a") { "x" }.noTitle())
            #expect(html == "<a title>x</a>")
        }

        @Test func `translate is written on the element`() throws {
            let html = try String(tag("a") { "x" }.translate(.init(value: "no")))
            #expect(html == #"<a translate="no">x</a>"#)
        }

        @Test func `virtualkeyboardpolicy is written on the element`() throws {
            let html = try String(tag("a") { "x" }.virtualkeyboardpolicy(.init(value: "manual")))
            #expect(html == #"<a virtualkeyboardpolicy="manual">x</a>"#)
        }

        @Test func `autoKeyboard is written on the element`() throws {
            let html = try String(tag("a") { "x" }.autoKeyboard())
            #expect(html == #"<a virtualkeyboardpolicy="auto">x</a>"#)
        }

        @Test func `manualKeyboard is written on the element`() throws {
            let html = try String(tag("a") { "x" }.manualKeyboard())
            #expect(html == #"<a virtualkeyboardpolicy="manual">x</a>"#)
        }

        @Test func `writingsuggestions is written on the element`() throws {
            let html = try String(tag("a") { "x" }.writingsuggestions(.init(value: "false")))
            #expect(html == #"<a writingsuggestions="false">x</a>"#)
        }

        @Test func `enableWritingSuggestions is written on the element`() throws {
            let html = try String(tag("a") { "x" }.enableWritingSuggestions())
            #expect(html == #"<a writingsuggestions="true">x</a>"#)
        }

        @Test func `disableWritingSuggestions is written on the element`() throws {
            let html = try String(tag("a") { "x" }.disableWritingSuggestions())
            #expect(html == #"<a writingsuggestions="false">x</a>"#)
        }

        @Test func `href is written on the element`() throws {
            let html = try String(tag("a") { "x" }.href(.init(value: "/a")))
            #expect(html == #"<a href="/a">x</a>"#)
        }

        @Test func `target anchor is written on the element`() throws {
            let html = try String(tag("a") { "x" }.target(anchor: .blank))
            #expect(html == #"<a target="_blank">x</a>"#)
        }

        @Test func `openInNewTab is written on the element`() throws {
            let html = try String(tag("a") { "x" }.openInNewTab())
            #expect(html == #"<a rel="noopener" target="_blank">x</a>"#)
        }

        @Test func `openInParent is written on the element`() throws {
            let html = try String(tag("a") { "x" }.openInParent())
            #expect(html == #"<a target="_parent">x</a>"#)
        }

        @Test func `openInTop is written on the element`() throws {
            let html = try String(tag("a") { "x" }.openInTop())
            #expect(html == #"<a target="_top">x</a>"#)
        }

        @Test func `quotes and brackets in a value are written as entities`() throws {
            let html = try String(tag("div").attribute("data-value", "value\" onclick=\"alert('XSS')"))
            #expect(html == #"<div data-value="value&quot; onclick=&quot;alert(&#39;XSS&#39;)"></div>"#)
        }

        @Test func `a value of markup is written as entities`() throws {
            let html = try String(tag("div").attribute("data-value", "<tag attr=\"value\" & 'quotes'> x<10 y>5"))
            #expect(html == #"<div data-value="&lt;tag attr=&quot;value&quot; &amp; &#39;quotes&#39;&gt; x&lt;10 y&gt;5"></div>"#)
        }

        @Test func `a value keeps its line breaks and other scripts`() throws {
            let html = try String(tag("div").attribute("data-value", "Line 1\nLine 2 日本語 🎉"))
            #expect(
                html == """
                    <div data-value="Line 1
                    Line 2 日本語 🎉"></div>
                    """
            )
        }

        @Test func `an ampersand in an address is written as an entity`() throws {
            let html = try String(tag("a").attribute("href", "/search?q=foo&bar=baz"))
            #expect(html == #"<a href="/search?q=foo&amp;bar=baz"></a>"#)
        }

        @Test func `a later value of the same name replaces the earlier one`() throws {
            let html = try String(tag("div").attribute("class", "first").attribute("class", "second"))
            #expect(html == #"<div class="second"></div>"#)
        }

        @Test func `a nil value writes no attribute`() throws {
            let html = try String(tag("div") { "x" }.attribute("class", String?.none))
            #expect(html == "<div>x</div>")
        }

        @Test func `attributes are written on a void element in order`() throws {
            let html = try String(tag("input").attribute("type", "text").attribute("required").attribute("value", ""))
            #expect(html == #"<input type="text" required value>"#)
        }

        @Test func `class names become the class attribute`() throws {
            let html = try String(tag("div") { "x" }.class(.row, .on))
            #expect(html == #"<div class="row on">x</div>"#)
        }

        @Test(arguments: [true, false]) func `a list of class names chosen at run time becomes the class attribute`(chosen: Bool) throws {
            let html = try String(tag("div") { "x" }.class(chosen ? [.row, .on] : [.row]))
            let expected = chosen ? #"<div class="row on">x</div>"# : #"<div class="row">x</div>"#
            #expect(html == expected)
        }

        @Test func `names given in two calls join into one class attribute`() throws {
            let html = try String(tag("div") { "x" }.class("shell").class("open"))
            #expect(html == #"<div class="open shell">x</div>"#)
        }

        @Test func `a class set on a styled element keeps the generated class`() throws {
            let html = try String(WHATWG.HTML.Document { tag("div") { "x" }.class("solo").inline(style: "color", "red") })
            #expect(html == #"<!doctype html><html><head><style>.color-0{color:red}</style></head><body><div class="color-0 solo">x</div></body></html>"#)
        }

        @Test func `the description of a view is its markup`() {
            let text = "\(Described())"
            #expect(text == #"<a href="/x">&lt;é&gt; 日本語</a>"#)
        }

        @Test
        func `an element writes its attributes in the order they were first set`() throws {
            let html = tag("a") { WHATWG.HTML.Text("x") }
                .attribute("href", "/a")
                .attribute("class", "row")
                .attribute("href", "/b")
                .attribute("hidden")

            #expect(try String(html) == "<a href=\"/b\" class=\"row\" hidden>x</a>")
        }

        @Test
        func `an attribute set to nil is not written`() throws {
            let html = tag("a") { WHATWG.HTML.Text("x") }
                .attribute("href", "/a")
                .attribute("class", "row")
                .attribute("href", String?.none)

            #expect(try String(html) == "<a class=\"row\">x</a>")
        }

        @Test
        func `a child does not inherit its parent's attributes`() throws {
            let html = tag("ul") {
                tag("li") { WHATWG.HTML.Text("x") }
                tag("li") { WHATWG.HTML.Text("y") }.attribute("class", "last")
            }
            .attribute("class", "list")

            #expect(try String(html).filter { !$0.isWhitespace } == "<ulclass=\"list\"><li>x</li><liclass=\"last\">y</li></ul>")
        }

        @Test
        func `an attribute value escapes quotes as well`() throws {
            let html = tag("b").attribute("title", "a&b<c>d\"e'f é")

            #expect(try String(html) == "<b title=\"a&amp;b&lt;c&gt;d&quot;e&#39;f é\"></b>")
        }

        @Test
        func `a long tag name and attribute name are written whole`() throws {
            let html = tag("a-custom-element-with-a-long-name").attribute("data-a-long-attribute-name", "v")

            #expect(
                try String(html)
                    == "<a-custom-element-with-a-long-name data-a-long-attribute-name=\"v\"></a-custom-element-with-a-long-name>"
            )
        }
    }

    extension WHATWG.HTML.Class.Name {
        fileprivate static let row: Self = "row"
        fileprivate static let on: Self = "on"
    }

    private struct Described: WHATWG.HTML.View, CustomStringConvertible {
        var body: some WHATWG.HTML.View {
            tag("a") { "<é> 日本語" }.attribute("href", "/x")
        }
    }
#endif
