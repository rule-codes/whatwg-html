import IETF_RFC_2045
import IETF_RFC_5646
import ISO_8601_1
import Testing
import WHATWG_HTML

private func written(_ value: Any) -> [String] {
    if let attribute = value as? any WHATWG.HTML.Attribute {
        guard let serialized = attribute.serialized else { return [] }
        return ["\(type(of: attribute).attribute)=\(serialized)"]
    }
    let mirror = Mirror(reflecting: value)
    return mirror.children.flatMap { child in
        if let text = child.value as? String, let label = child.label { return ["\(label)=\(text)"] }
        if child.label == "form", let id = child.value as? WHATWG.HTML.Id.Attribute {
            return ["form=\(id.rawValue)"]
        }
        return written(child.value)
    }
}

private typealias ExternalObjectType = WHATWG.HTML.ExternalObject.`Type`.Attribute
private typealias LinkType = WHATWG.HTML.Link.`Type`.Attribute
private typealias SourceType = WHATWG.HTML.Source.`Type`.Attribute

@available(*, deprecated)
private let elements: [(any WHATWG.HTML.Element, [String])] = [
    (WHATWG.HTML.BidirectionalTextOverride.Element(dir: .rtl), ["dir=rtl"]),
    (WHATWG.HTML.BlockQuote.Element(cite: "/c"), ["cite=/c"]),
    (WHATWG.HTML.Canvas.Element(width: 1, height: 2), ["width=1", "height=2"]),
    (
        WHATWG.HTML.ContentTemplate.Element(
            shadowrootmode: .open,
            shadowrootclonable: true,
            shadowrootdelegatesfocus: true
        ),
        ["shadowrootmode=open", "shadowrootclonable=", "shadowrootdelegatesfocus="]
    ),
    (WHATWG.HTML.Data.Element(value: "1"), ["value=1"]),
    (WHATWG.HTML.Definition.Element(title: "t"), ["title=t"]),
    (WHATWG.HTML.Del.Element(cite: "/c", datetime: "2026"), ["cite=/c", "datetime=2026"]),
    (WHATWG.HTML.Details.Element(open: true, name: "n"), ["open=", "name=n"]),
    (WHATWG.HTML.Dialog.Element(open: true), ["open="]),
    (WHATWG.HTML.Directory.Element(compact: true), ["compact="]),
    (
        WHATWG.HTML.Embed.Element(src: "/s", type: "image/png", width: 1, height: 2),
        ["src=/s", "type=image/png", "width=1", "height=2"]
    ),
    (
        WHATWG.HTML.FencedFrame.Element(allow: "fullscreen", height: 2, width: 1),
        ["allow=fullscreen", "height=2", "width=1"]
    ),
    (
        WHATWG.HTML.FieldSet.Element(disabled: true, form: "f", name: "n"),
        ["disabled=", "form=f", "name=n"]
    ),
    (
        WHATWG.HTML.Font.Element(color: "red", face: "serif", size: "2"),
        ["color=red", "face=serif", "size=2"]
    ),
    (WHATWG.HTML.Frameset.Element(cols: 1, rows: 2), ["cols=1", "rows=2"]),
    (WHATWG.HTML.HtmlRoot.Element(xmlns: .html), ["xmlns=http://www.w3.org/1999/xhtml"]),
    (WHATWG.HTML.InlineQuotation.Element(cite: "/c"), ["cite=/c"]),
    (WHATWG.HTML.InsertedText.Element(cite: "/c", datetime: "2026"), ["cite=/c", "datetime=2026"]),
    (WHATWG.HTML.Label.Element(for: "f"), ["for=f"]),
    (WHATWG.HTML.ListItem.Element(value: 3), ["value=3"]),
    (WHATWG.HTML.Map.Element(name: "m"), ["name=m"]),
    (
        WHATWG.HTML.Marquee.Element(bgcolor: "red", height: 2, loop: true, width: 1),
        ["bgcolor=red", "height=2", "loop=", "width=1"]
    ),
    (
        WHATWG.HTML.Meta.Element(name: "viewport", content: "c", media: "screen"),
        ["content=c", "media=screen", "name=viewport"]
    ),
    (WHATWG.HTML.Meta.Element(content: "c", media: "screen"), ["content=c", "media=screen"]),
    (
        WHATWG.HTML.Meta.Element(httpEquiv: "refresh", content: "5"),
        ["content=5", "http-equiv=refresh"]
    ),
    (
        WHATWG.HTML.Option.Element(disabled: true, label: "l", selected: true, value: "v"),
        ["disabled=", "label=l", "selected=", "value=v"]
    ),
    (WHATWG.HTML.OptionGroup.Element(disabled: true, label: "l"), ["disabled=", "label=l"]),
    (WHATWG.HTML.OrderedList.Element(reversed: true, start: 2), ["reversed=", "start=2"]),
    (WHATWG.HTML.Output.Element(for: "f", form: "g", name: "n"), ["for=f", "form=g", "name=n"]),
    (WHATWG.HTML.Param.Element(name: "n", value: "v"), ["name=n", "value=v"]),
    (WHATWG.HTML.ProgressIndicator.Element(maximum: 2, value: .init(1)), ["max=2", "value=1.0"]),
    (
        WHATWG.HTML.Style.Element(media: "screen", blocking: "render", nonce: "n", title: "t"),
        ["media=screen", "blocking=render", "nonce=n", "title=t"]
    ),
    (WHATWG.HTML.TableColumn.Element(span: 2, width: 1), ["span=2", "width=1"]),
    (WHATWG.HTML.TableColumnGroup.Element(span: 2), ["span=2"]),
    (
        WHATWG.HTML.TableDataCell.Element(colspan: 2, headers: "h", rowspan: 3),
        ["colspan=2", "headers=h", "rowspan=3"]
    ),
    (WHATWG.HTML.Time.Element(datetime: "2026"), ["datetime=2026"]),
    (
        WHATWG.HTML.Track.Element(default: true, kind: "captions", src: "/t", srclang: "en", label: "l"),
        ["default=", "kind=captions", "src=/t", "srclang=en", "label=l"]
    ),
    (WHATWG.HTML.WebComponentSlot.Element(name: "n"), ["name=n"]),
]

@available(*, deprecated)
private let values: [(any WHATWG.HTML.Attribute, String)] = [
    (WHATWG.HTML.Abbr.Attribute(value: "a"), "abbr=a"),
    (WHATWG.HTML.Accept.Attribute(.png), "accept=image/png"),
    (WHATWG.HTML.Accept.Attribute([.png, .gif]), "accept=image/png, image/gif"),
    (WHATWG.HTML.Accept.Attribute(.png, .gif), "accept=image/png, image/gif"),
    (WHATWG.HTML.Accept.Attribute(.extension("doc"), .ext(".pdf")), "accept=.doc, .pdf"),
    (
        WHATWG.HTML.Accept.Attribute(.mime("text/x"), .init(contentType: .textCSS), "a/b"),
        "accept=text/x, text/css, a/b"
    ),
    (WHATWG.HTML.Color.Attribute(value: "red"), "color=red"),
    (WHATWG.HTML.Cols.Attribute(value: "2"), "cols=2"),
    (WHATWG.HTML.Cols.Attribute(integerLiteral: 3), "cols=3"),
    (WHATWG.HTML.Allowfullscreen.Attribute(rawValue: true), "allowfullscreen="),
    (WHATWG.HTML.Compact.Attribute(rawValue: true), "compact="),
    (WHATWG.HTML.Default.Attribute(rawValue: true), "default="),
    (WHATWG.HTML.Defer.Attribute(rawValue: true), "defer="),
    (WHATWG.HTML.DisablePictureInPicture.Attribute(rawValue: true), "disablepictureinpicture="),
    (WHATWG.HTML.Inert.Attribute(rawValue: true), "inert="),
    (WHATWG.HTML.Ismap.Attribute(rawValue: true), "ismap="),
    (WHATWG.HTML.Itemscope.Attribute(rawValue: true), "itemscope="),
    (WHATWG.HTML.Multiple.Attribute(rawValue: true), "multiple="),
    (WHATWG.HTML.NoResize.Attribute(rawValue: true), "noresize="),
    (WHATWG.HTML.Nomodule.Attribute(rawValue: true), "nomodule="),
    (WHATWG.HTML.Novalidate.Attribute(rawValue: true), "novalidate="),
    (WHATWG.HTML.Playsinline.Attribute(rawValue: true), "playsinline="),
    (WHATWG.HTML.Readonly.Attribute(rawValue: true), "readonly="),
    (WHATWG.HTML.Selected.Attribute(rawValue: true), "selected="),
    (WHATWG.HTML.ShadowRootClonable.Attribute(rawValue: true), "shadowrootclonable="),
    (WHATWG.HTML.Truespeed.Attribute(rawValue: true), "truespeed="),
    (WHATWG.HTML.Content.Attribute(rawValue: true.description)!, "content=true"),
    (WHATWG.HTML.Contenteditable.Attribute(booleanLiteral: true), "contenteditable=true"),
    (WHATWG.HTML.Draggable.Attribute(booleanLiteral: false), "draggable=false"),
    (WHATWG.HTML.Data.Attribute(name: 1, value: 2), "data=2"),
    (WHATWG.HTML.Dirname.Attribute(value: "d"), "dirname=d"),
    (WHATWG.HTML.Elementtiming.Attribute(value: "e"), "elementtiming=e"),
    (WHATWG.HTML.Elementtiming.Attribute(category: .nav, name: "a"), "elementtiming=nav-a"),
    (WHATWG.HTML.Elementtiming.Attribute(category: .footer, name: "a"), "elementtiming=footer-a"),
    (WHATWG.HTML.Elementtiming.Attribute(category: .text, name: "a"), "elementtiming=text-a"),
    (
        WHATWG.HTML.Elementtiming.Attribute(category: .interactive, name: "a"),
        "elementtiming=interactive-a"
    ),
    (WHATWG.HTML.Elementtiming.Attribute(category: .layout, name: "a"), "elementtiming=layout-a"),
    (WHATWG.HTML.EncType.Attribute(value: "e"), "enctype=e"),
    (WHATWG.HTML.Exportparts.Attribute(["a", "b"]), "exportparts=a, b"),
    (WHATWG.HTML.ExternalObject.Data.Attribute(value: "d"), "data=d"),
    (WHATWG.HTML.ExternalObject.Form.Attribute(value: "f"), "form=f"),
    (ExternalObjectType(value: "t"), "type=t"),
    (WHATWG.HTML.Face.Attribute(value: "f"), "face=f"),
    (WHATWG.HTML.For.Attribute(value: "f"), "for=f"),
    (WHATWG.HTML.FrameBorder.Attribute(value: "0"), "frameborder=0"),
    (WHATWG.HTML.Height.Attribute(value: "1"), "height=1"),
    (WHATWG.HTML.ImageSizes.Attribute(value: "s"), "imagesizes=s"),
    (WHATWG.HTML.ImageSrcSet.Attribute(value: "s"), "imagesrcset=s"),
    (WHATWG.HTML.Label.Attribute(value: "l"), "label=l"),
    (WHATWG.HTML.Lang.Attribute(language: .init(grandfathered: .iKlingon)), "lang=i-klingon"),
    (WHATWG.HTML.Lang.Attribute.english, "lang=en"),
    (WHATWG.HTML.Lang.Attribute.french, "lang=fr"),
    (WHATWG.HTML.Lang.Attribute.german, "lang=de"),
    (WHATWG.HTML.Lang.Attribute.spanish, "lang=es"),
    (WHATWG.HTML.Lang.Attribute.italian, "lang=it"),
    (WHATWG.HTML.Lang.Attribute.japanese, "lang=ja"),
    (WHATWG.HTML.Lang.Attribute.chinese, "lang=zh"),
    (WHATWG.HTML.Lang.Attribute.russian, "lang=ru"),
    (WHATWG.HTML.Lang.Attribute.arabic, "lang=ar"),
    (WHATWG.HTML.Lang.Attribute.americanEnglish, "lang=en-US"),
    (WHATWG.HTML.Lang.Attribute.britishEnglish, "lang=en-GB"),
    (LinkType(value: "t"), "type=t"),
    (WHATWG.HTML.List.Attribute(value: "l"), "list=l"),
    (WHATWG.HTML.MarginHeight.Attribute(value: "1"), "marginheight=1"),
    (WHATWG.HTML.MarginWidth.Attribute(value: "1"), "marginwidth=1"),
    (WHATWG.HTML.Max.Attribute(value: "1"), "max=1"),
    (WHATWG.HTML.Max.Attribute.date(2026, month: 1, day: 2), "max=2026-01-02"),
    (WHATWG.HTML.Max.Attribute.month(2026, month: 1), "max=2026-01"),
    (WHATWG.HTML.Max.Attribute.week(2026, week: 1), "max=2026-W01"),
    (WHATWG.HTML.Max.Attribute.time(1, minute: 2), "max=01:02"),
    (
        WHATWG.HTML.Max.Attribute.dateTimeLocal(2026, month: 1, day: 2, hour: 3, minute: 4),
        "max=2026-01-02T03:04"
    ),
    (WHATWG.HTML.Min.Attribute(value: "1"), "min=1"),
    (WHATWG.HTML.Min.Attribute.date(2026, month: 1, day: 2), "min=2026-01-02"),
    (WHATWG.HTML.Min.Attribute.month(2026, month: 1), "min=2026-01"),
    (WHATWG.HTML.Min.Attribute.week(2026, week: 1), "min=2026-W01"),
    (WHATWG.HTML.Min.Attribute.time(1, minute: 2), "min=01:02"),
    (
        WHATWG.HTML.Min.Attribute.dateTimeLocal(2026, month: 1, day: 2, hour: 3, minute: 4),
        "min=2026-01-02T03:04"
    ),
    (WHATWG.HTML.Media.Attribute(value: "screen"), "media=screen"),
    (WHATWG.HTML.Name.Attribute(value: "n"), "name=n"),
    (WHATWG.HTML.PopoverTarget.Attribute(value: "p"), "popovertarget=p"),
    (WHATWG.HTML.Poster.Attribute(value: "p"), "poster=p"),
    (WHATWG.HTML.Rel.Attribute.alternate, "rel=alternate"),
    (WHATWG.HTML.Rel.Attribute.author, "rel=author"),
    (WHATWG.HTML.Rel.Attribute.help, "rel=help"),
    (WHATWG.HTML.Rel.Attribute.license, "rel=license"),
    (WHATWG.HTML.Rel.Attribute.next, "rel=next"),
    (WHATWG.HTML.Rel.Attribute.prev, "rel=prev"),
    (WHATWG.HTML.Rel.Attribute.search, "rel=search"),
    (WHATWG.HTML.Rel.Attribute.manifest, "rel=manifest"),
    (WHATWG.HTML.Rel.Attribute.modulepreload, "rel=modulepreload"),
    (WHATWG.HTML.Rel.Attribute.prefetch, "rel=prefetch"),
    (WHATWG.HTML.Rel.Attribute.preconnect, "rel=preconnect"),
    (WHATWG.HTML.Rel.Attribute.dnsPrefetch, "rel=dns-prefetch"),
    (WHATWG.HTML.Rel.Attribute.bookmark, "rel=bookmark"),
    (WHATWG.HTML.Rel.Attribute.nofollow, "rel=nofollow"),
    (WHATWG.HTML.Rel.Attribute.tag, "rel=tag"),
    (WHATWG.HTML.Rel.Attribute.me, "rel=me"),
    (WHATWG.HTML.Rel.Attribute.privacyPolicy, "rel=privacy-policy"),
    (WHATWG.HTML.Rel.Attribute.termsOfService, "rel=terms-of-service"),
    (WHATWG.HTML.Scope.Attribute.row, "scope=row"),
    (WHATWG.HTML.Scope.Attribute.col, "scope=col"),
    (WHATWG.HTML.Scope.Attribute.rowgroup, "scope=rowgroup"),
    (WHATWG.HTML.Scope.Attribute.colgroup, "scope=colgroup"),
    (WHATWG.HTML.Scope.Attribute(value: "row"), "scope=row"),
    (WHATWG.HTML.ShadowRootMode.Attribute(value: "open"), "shadowrootmode=open"),
    (WHATWG.HTML.ShadowRootMode.Attribute.closed, "shadowrootmode=closed"),
    (WHATWG.HTML.Size.Attribute(value: "1"), "size=1"),
    (SourceType(value: "t"), "type=t"),
    (SourceType(contentType: .imagePNG), "type=image/png"),
    (WHATWG.HTML.SrcLang.Attribute(value: "en"), "srclang=en"),
    (WHATWG.HTML.Style.Attribute(properties: ["color": "red"]), "style=color: red"),
    (["color": "red", "margin": "0"] as WHATWG.HTML.Style.Attribute, "style=color: red; margin: 0"),
    (["a", "b"] as WHATWG.HTML.Title.Attribute, "title=a\nb"),
    (WHATWG.HTML.Title.Attribute.empty, "title="),
    (WHATWG.HTML.Value.Attribute<Int>(1), "value=1"),
    (WHATWG.HTML.Value.Attribute<String>(extendedGraphemeClusterLiteral: "a"), "value=a"),
    (WHATWG.HTML.Value.Attribute<String>(unicodeScalarLiteral: "b"), "value=b"),
    (WHATWG.HTML.Width.Attribute(value: "1"), "width=1"),
    (WHATWG.HTML.Href.Attribute.anchor("a"), "href=#a"),
    (WHATWG.HTML.Href.Attribute.anchor("#a"), "href=#a"),
    (WHATWG.HTML.Autocomplete.Attribute.section("s", .webauthn), "autocomplete=section-s webauthn"),
    (WHATWG.HTML.DateTime.Attribute.year(2026), "datetime=2026"),
    (WHATWG.HTML.DateTime.Attribute.yearMonth(year: 2026, month: 1), "datetime=2026-01"),
    (WHATWG.HTML.DateTime.Attribute.time(hour: 1, minute: 2), "datetime=01:02"),
    (WHATWG.HTML.DateTime.Attribute.time(hour: 1, minute: 2, second: 3), "datetime=01:02:03"),
    (WHATWG.HTML.DateTime.Attribute.duration("P1D"), "datetime=P1D"),
]

@Suite struct `WHATWG.HTML.Attribute Tests` {

    @available(*, deprecated)
    @Test(arguments: elements)
    func `An element carries the attributes it is given`(element: any WHATWG.HTML.Element, attributes: [String]) {
        #expect(written(element).sorted() == attributes.sorted())
    }

    @available(*, deprecated)
    @Test(arguments: values)
    func `An attribute is written under its name`(attribute: any WHATWG.HTML.Attribute, expected: String) {
        #expect(written(attribute) == [expected])
    }

    @available(*, deprecated)
    @Test func `A character set keyword names its encoding`() {
        let keywords: [(WHATWG.HTML.CharSet.Attribute, String)] = [
            (.utf8, "utf-8"), (.utf16, "utf-16"), (.utf16BE, "utf-16be"), (.utf16LE, "utf-16le"),
            (.iso8859_1, "iso-8859-1"), (.iso8859_2, "iso-8859-2"), (.iso8859_15, "iso-8859-15"),
            (.windows1250, "windows-1250"), (.windows1251, "windows-1251"),
            (.windows1252, "windows-1252"), (.windows1256, "windows-1256"), (.koi8r, "koi8-r"),
            (.koi8u, "koi8-u"), (.macRoman, "macintosh"), (.ibm866, "ibm866"), (.gbk, "gbk"),
            (.gb18030, "gb18030"), (.big5, "big5"), (.eucJp, "euc-jp"), (.iso2022Jp, "iso-2022-jp"),
            (.shiftJis, "shift_jis"), (.eucKr, "euc-kr"),
        ]
        for (keyword, name) in keywords {
            #expect(keyword.description == name)
        }
    }
}
