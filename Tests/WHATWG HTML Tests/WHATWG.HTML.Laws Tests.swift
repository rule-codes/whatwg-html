import Testing
import WHATWG_HTML
import WHATWG_HTML_Test_Support

private typealias ButtonType = WHATWG.HTML.Button.`Type`.Attribute
private typealias ExternalObjectType = WHATWG.HTML.ExternalObject.`Type`.Attribute
private typealias InputType = WHATWG.HTML.Input.`Type`.Attribute
private typealias LinkType = WHATWG.HTML.Link.`Type`.Attribute
private typealias OrderedListType = WHATWG.HTML.OrderedList.`Type`.Attribute
private typealias ScriptType = WHATWG.HTML.Script.`Type`.Attribute
private typealias SourceType = WHATWG.HTML.Source.`Type`.Attribute

@available(*, deprecated)
private let elements: [any WHATWG.HTML.Element.Type] = [
    WHATWG.HTML.Abbreviation.Element.self,
    WHATWG.HTML.Address.Element.self,
    WHATWG.HTML.Anchor.Element.self,
    WHATWG.HTML.Area.Element.self,
    WHATWG.HTML.Article.Element.self,
    WHATWG.HTML.Aside.Element.self,
    WHATWG.HTML.Audio.Element.self,
    WHATWG.HTML.B.Element.self,
    WHATWG.HTML.BR.Element.self,
    WHATWG.HTML.Base.Element.self,
    WHATWG.HTML.BidirectionalIsolate.Element.self,
    WHATWG.HTML.BidirectionalTextOverride.Element.self,
    WHATWG.HTML.Big.Element.self,
    WHATWG.HTML.BlockQuote.Element.self,
    WHATWG.HTML.Body.Element.self,
    WHATWG.HTML.Button.Element.self,
    WHATWG.HTML.Canvas.Element.self,
    WHATWG.HTML.Caption.Element.self,
    WHATWG.HTML.Center.Element.self,
    WHATWG.HTML.Cite.Element.self,
    WHATWG.HTML.Code.Element.self,
    WHATWG.HTML.ContentDivision.Element.self,
    WHATWG.HTML.ContentSpan.Element.self,
    WHATWG.HTML.ContentTemplate.Element.self,
    WHATWG.HTML.Data.Element.self,
    WHATWG.HTML.DataList.Element.self,
    WHATWG.HTML.Definition.Element.self,
    WHATWG.HTML.Del.Element.self,
    WHATWG.HTML.DescriptionDetails.Element.self,
    WHATWG.HTML.DescriptionList.Element.self,
    WHATWG.HTML.DescriptionTerm.Element.self,
    WHATWG.HTML.Details.Element.self,
    WHATWG.HTML.Dialog.Element.self,
    WHATWG.HTML.Directory.Element.self,
    WHATWG.HTML.DisclosureSummary.Element.self,
    WHATWG.HTML.Embed.Element.self,
    WHATWG.HTML.EmbedFallback.Element.self,
    WHATWG.HTML.Emphasis.Element.self,
    WHATWG.HTML.ExternalObject.Element.self,
    WHATWG.HTML.FieldSet.Element.self,
    WHATWG.HTML.Figure.Element.self,
    WHATWG.HTML.FigureCaption.Element.self,
    WHATWG.HTML.Font.Element.self,
    WHATWG.HTML.Footer.Element.self,
    WHATWG.HTML.Form.Element.self,
    WHATWG.HTML.Frame.Element.self,
    WHATWG.HTML.FrameFallback.Element.self,
    WHATWG.HTML.Frameset.Element.self,
    WHATWG.HTML.H1.Element.self,
    WHATWG.HTML.H2.Element.self,
    WHATWG.HTML.H3.Element.self,
    WHATWG.HTML.H4.Element.self,
    WHATWG.HTML.H5.Element.self,
    WHATWG.HTML.H6.Element.self,
    WHATWG.HTML.Head.Element.self,
    WHATWG.HTML.Header.Element.self,
    WHATWG.HTML.HeadingGroup.Element.self,
    WHATWG.HTML.HtmlRoot.Element.self,
    WHATWG.HTML.IdiomaticText.Element.self,
    WHATWG.HTML.Image.Element.self,
    WHATWG.HTML.InlineFrame.Element.self,
    WHATWG.HTML.InlineQuotation.Element.self,
    WHATWG.HTML.Input.Element.self,
    WHATWG.HTML.InsertedText.Element.self,
    WHATWG.HTML.KeyboardInput.Element.self,
    WHATWG.HTML.Label.Element.self,
    WHATWG.HTML.Legend.Element.self,
    WHATWG.HTML.LineBreakOpportunity.Element.self,
    WHATWG.HTML.Link.Element.self,
    WHATWG.HTML.ListItem.Element.self,
    WHATWG.HTML.Main.Element.self,
    WHATWG.HTML.Map.Element.self,
    WHATWG.HTML.Mark.Element.self,
    WHATWG.HTML.Marquee.Element.self,
    WHATWG.HTML.Menu.Element.self,
    WHATWG.HTML.Meta.Element.self,
    WHATWG.HTML.Meter.Element.self,
    WHATWG.HTML.NavigationSection.Element.self,
    WHATWG.HTML.NoBr.Element.self,
    WHATWG.HTML.Noscript.Element.self,
    WHATWG.HTML.Option.Element.self,
    WHATWG.HTML.OptionGroup.Element.self,
    WHATWG.HTML.OrderedList.Element.self,
    WHATWG.HTML.Output.Element.self,
    WHATWG.HTML.Paragraph.Element.self,
    WHATWG.HTML.Param.Element.self,
    WHATWG.HTML.Picture.Element.self,
    WHATWG.HTML.PlainText.Element.self,
    WHATWG.HTML.PreformattedText.Element.self,
    WHATWG.HTML.ProgressIndicator.Element.self,
    WHATWG.HTML.Ruby.Element.self,
    WHATWG.HTML.RubyBase.Element.self,
    WHATWG.HTML.RubyParenthesis.Element.self,
    WHATWG.HTML.RubyText.Element.self,
    WHATWG.HTML.RubyTextContainer.Element.self,
    WHATWG.HTML.Samp.Element.self,
    WHATWG.HTML.Script.Element.self,
    WHATWG.HTML.Search.Element.self,
    WHATWG.HTML.Section.Element.self,
    WHATWG.HTML.Select.Element.self,
    WHATWG.HTML.Small.Element.self,
    WHATWG.HTML.Source.Element.self,
    WHATWG.HTML.Strike.Element.self,
    WHATWG.HTML.Strikethrough.Element.self,
    WHATWG.HTML.StrongImportance.Element.self,
    WHATWG.HTML.Style.Element.self,
    WHATWG.HTML.Subscript.Element.self,
    WHATWG.HTML.Superscript.Element.self,
    WHATWG.HTML.Table.Element.self,
    WHATWG.HTML.TableBody.Element.self,
    WHATWG.HTML.TableColumn.Element.self,
    WHATWG.HTML.TableColumnGroup.Element.self,
    WHATWG.HTML.TableDataCell.Element.self,
    WHATWG.HTML.TableFoot.Element.self,
    WHATWG.HTML.TableHead.Element.self,
    WHATWG.HTML.TableHeader.Element.self,
    WHATWG.HTML.TableRow.Element.self,
    WHATWG.HTML.TeletypeText.Element.self,
    WHATWG.HTML.Textarea.Element.self,
    WHATWG.HTML.ThematicBreak.Element.self,
    WHATWG.HTML.Time.Element.self,
    WHATWG.HTML.Title.Element.self,
    WHATWG.HTML.Track.Element.self,
    WHATWG.HTML.UnarticulatedAnnotation.Element.self,
    WHATWG.HTML.UnorderedList.Element.self,
    WHATWG.HTML.Variable.Element.self,
    WHATWG.HTML.Video.Element.self,
    WHATWG.HTML.WebComponentSlot.Element.self,
]

@available(*, deprecated)
private let booleans: [any WHATWG.HTML.BooleanAttribute.Type] = [
    WHATWG.HTML.Allowfullscreen.Attribute.self,
    WHATWG.HTML.Async.Attribute.self,
    WHATWG.HTML.Autofocus.Attribute.self,
    WHATWG.HTML.Autoplay.Attribute.self,
    WHATWG.HTML.Checked.Attribute.self,
    WHATWG.HTML.Compact.Attribute.self,
    WHATWG.HTML.Controls.Attribute.self,
    WHATWG.HTML.Default.Attribute.self,
    WHATWG.HTML.Defer.Attribute.self,
    WHATWG.HTML.DisablePictureInPicture.Attribute.self,
    WHATWG.HTML.DisableRemotePlayback.Attribute.self,
    WHATWG.HTML.Disabled.Attribute.self,
    WHATWG.HTML.FormNovalidate.Attribute.self,
    WHATWG.HTML.Inert.Attribute.self,
    WHATWG.HTML.Ismap.Attribute.self,
    WHATWG.HTML.Itemscope.Attribute.self,
    WHATWG.HTML.Loop.Attribute.self,
    WHATWG.HTML.Multiple.Attribute.self,
    WHATWG.HTML.Muted.Attribute.self,
    WHATWG.HTML.NoResize.Attribute.self,
    WHATWG.HTML.Nomodule.Attribute.self,
    WHATWG.HTML.Novalidate.Attribute.self,
    WHATWG.HTML.Open.Attribute.self,
    WHATWG.HTML.Playsinline.Attribute.self,
    WHATWG.HTML.Readonly.Attribute.self,
    WHATWG.HTML.Required.Attribute.self,
    WHATWG.HTML.Reversed.Attribute.self,
    WHATWG.HTML.Selected.Attribute.self,
    WHATWG.HTML.ShadowRootClonable.Attribute.self,
    WHATWG.HTML.ShadowRootDelegatesFocus.Attribute.self,
    WHATWG.HTML.Spellcheck.Attribute.self,
    WHATWG.HTML.Truespeed.Attribute.self,
]

@available(*, deprecated)
private let strings: [any WHATWG.HTML.StringAttribute.Type] = [
    WHATWG.HTML.Abbr.Attribute.self,
    WHATWG.HTML.AcceptCharset.Attribute.self,
    WHATWG.HTML.Action.Attribute.self,
    WHATWG.HTML.Allow.Attribute.self,
    WHATWG.HTML.Alt.Attribute.self,
    WHATWG.HTML.As.Attribute.self,
    WHATWG.HTML.Autocapitalize.Attribute.self,
    WHATWG.HTML.Autocomplete.Attribute.self,
    WHATWG.HTML.Autocorrect.Attribute.self,
    WHATWG.HTML.Behavior.Attribute.self,
    WHATWG.HTML.Blocking.Attribute.self,
    ButtonType.self,
    WHATWG.HTML.Capture.Attribute.self,
    WHATWG.HTML.Cite.Attribute.self,
    WHATWG.HTML.Class.Attribute.self,
    WHATWG.HTML.ColSpan.Attribute.self,
    WHATWG.HTML.Color.Attribute.self,
    WHATWG.HTML.Cols.Attribute.self,
    WHATWG.HTML.Content.Attribute.self,
    WHATWG.HTML.Contenteditable.Attribute.self,
    WHATWG.HTML.ControlsList.Attribute.self,
    WHATWG.HTML.Crossorigin.Attribute.self,
    WHATWG.HTML.DateTime.Attribute.self,
    WHATWG.HTML.Decoding.Attribute.self,
    WHATWG.HTML.Dir.Attribute.self,
    WHATWG.HTML.Direction.Attribute.self,
    WHATWG.HTML.Dirname.Attribute.self,
    WHATWG.HTML.Draggable.Attribute.self,
    WHATWG.HTML.EncType.Attribute.self,
    WHATWG.HTML.Enterkeyhint.Attribute.self,
    WHATWG.HTML.ExternalObject.Data.Attribute.self,
    WHATWG.HTML.ExternalObject.Form.Attribute.self,
    ExternalObjectType.self,
    WHATWG.HTML.Face.Attribute.self,
    WHATWG.HTML.FetchPriority.Attribute.self,
    WHATWG.HTML.Font.Size.Attribute.self,
    WHATWG.HTML.For.Attribute.self,
    WHATWG.HTML.FormAction.Attribute.self,
    WHATWG.HTML.FormEncType.Attribute.self,
    WHATWG.HTML.FormMethod.Attribute.self,
    WHATWG.HTML.FormTarget.Attribute.self,
    WHATWG.HTML.FrameBorder.Attribute.self,
    WHATWG.HTML.Headers.Attribute.self,
    WHATWG.HTML.Height.Attribute.self,
    WHATWG.HTML.Hidden.Attribute.self,
    WHATWG.HTML.Href.Attribute.self,
    WHATWG.HTML.Hreflang.Attribute.self,
    WHATWG.HTML.HttpEquiv.Attribute.self,
    WHATWG.HTML.Id.Attribute.self,
    WHATWG.HTML.ImageSizes.Attribute.self,
    WHATWG.HTML.ImageSrcSet.Attribute.self,
    WHATWG.HTML.Inputmode.Attribute.self,
    WHATWG.HTML.Integrity.Attribute.self,
    WHATWG.HTML.Is.Attribute.self,
    WHATWG.HTML.Itemid.Attribute.self,
    WHATWG.HTML.Itemprop.Attribute.self,
    WHATWG.HTML.Itemref.Attribute.self,
    WHATWG.HTML.Itemtype.Attribute.self,
    WHATWG.HTML.Kind.Attribute.self,
    WHATWG.HTML.Label.Attribute.self,
    WHATWG.HTML.Lang.Attribute.self,
    LinkType.self,
    WHATWG.HTML.List.Attribute.self,
    WHATWG.HTML.Loading.Attribute.self,
    WHATWG.HTML.MarginHeight.Attribute.self,
    WHATWG.HTML.MarginWidth.Attribute.self,
    WHATWG.HTML.Max.Attribute.self,
    WHATWG.HTML.Media.Attribute.self,
    WHATWG.HTML.Meta.Name.Attribute.self,
    WHATWG.HTML.Meta.Property.Attribute.self,
    WHATWG.HTML.Method.Attribute.self,
    WHATWG.HTML.Min.Attribute.self,
    WHATWG.HTML.Name.Attribute.self,
    WHATWG.HTML.Nonce.Attribute.self,
    OrderedListType.self,
    WHATWG.HTML.Part.Attribute.self,
    WHATWG.HTML.Pattern.Attribute.self,
    WHATWG.HTML.Ping.Attribute.self,
    WHATWG.HTML.Placeholder.Attribute.self,
    WHATWG.HTML.Popover.Attribute.self,
    WHATWG.HTML.PopoverTarget.Attribute.self,
    WHATWG.HTML.PopoverTargetAction.Attribute.self,
    WHATWG.HTML.Poster.Attribute.self,
    WHATWG.HTML.Preload.Attribute.self,
    WHATWG.HTML.ReferrerPolicy.Attribute.self,
    WHATWG.HTML.Rel.Attribute.self,
    WHATWG.HTML.RowSpan.Attribute.self,
    WHATWG.HTML.Rows.Attribute.self,
    WHATWG.HTML.Scope.Attribute.self,
    ScriptType.self,
    WHATWG.HTML.Scrolling.Attribute.self,
    WHATWG.HTML.ShadowRootMode.Attribute.self,
    WHATWG.HTML.Size.Attribute.self,
    WHATWG.HTML.Sizes.Attribute.self,
    WHATWG.HTML.Slot.Attribute.self,
    SourceType.self,
    WHATWG.HTML.Span.Attribute.self,
    WHATWG.HTML.Src.Attribute.self,
    WHATWG.HTML.SrcLang.Attribute.self,
    WHATWG.HTML.SrcSet.Attribute.self,
    WHATWG.HTML.Start.Attribute.self,
    WHATWG.HTML.Step.Attribute.self,
    WHATWG.HTML.Style.Attribute.self,
    WHATWG.HTML.Target.Attribute.self,
    WHATWG.HTML.Title.Attribute.self,
    WHATWG.HTML.Translate.Attribute.self,
    WHATWG.HTML.Usemap.Attribute.self,
    WHATWG.HTML.Virtualkeyboardpolicy.Attribute.self,
    WHATWG.HTML.Width.Attribute.self,
    WHATWG.HTML.Wrap.Attribute.self,
    WHATWG.HTML.Writingsuggestions.Attribute.self,
    WHATWG.HTML.Xmlns.Attribute.self,
]

private let others: [any WHATWG.HTML.Attribute] = [
    WHATWG.HTML.Accept.Attribute(.png, .extension("doc")),
    WHATWG.HTML.CharSet.Attribute.utf8,
    WHATWG.HTML.Data.Attribute(name: "a", value: "a \"b\" & <c>"),
    WHATWG.HTML.Download.Attribute(),
    WHATWG.HTML.Download.Attribute(false),
    WHATWG.HTML.Download.Attribute("a b"),
    WHATWG.HTML.Exportparts.Attribute("a", "b"),
    WHATWG.HTML.High.Attribute(1),
    InputType.datetimeLocal,
    WHATWG.HTML.Low.Attribute(0.5),
    WHATWG.HTML.Maxlength.Attribute(1),
    WHATWG.HTML.Minlength.Attribute.none,
    WHATWG.HTML.Optimum.Attribute(1e21),
    WHATWG.HTML.Tabindex.Attribute.notTabbable,
    WHATWG.HTML.Value.Attribute<Int>(1),
]

private let texts = ["", "2", "ANY", "a  b", "#m", "\n\u{A0}\"'&amp;<é>"]

private struct Card: WHATWG.HTML.Element {
    static var tag: String { "My Card" }
    static let categories: Set<WHATWG.HTML.Content.Category> = [.phrasing]
    static let content: WHATWG.HTML.Content = .init(model: .flow)
}

private struct Embedding: WHATWG.HTML.Element {
    static var tag: String { "br" }
    static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .embedded]
    static let content: WHATWG.HTML.Content = .init(model: .phrasing)
}

private struct Link: WHATWG.HTML.Element {
    static var tag: String { "a" }
    static let categories: Set<WHATWG.HTML.Content.Category> = [.flow, .phrasing]
    static let content: WHATWG.HTML.Content = .init(model: .phrasing)
}

private struct Spaced: WHATWG.HTML.Attribute {
    static var attribute: String { "data label" }
    var serialized: String? { "a" }
}

private struct Labelled: WHATWG.HTML.Attribute {
    static var attribute: String { "label" }
    var id: Int
    var serialized: String?

    static func == (lhs: Self, rhs: Self) -> Bool { lhs.id == rhs.id }

    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

private struct Silent: WHATWG.HTML.BooleanAttribute {
    static var attribute: String { "silent" }
    var rawValue: Bool
    var serialized: String? { "" }
}

private struct Quoted: WHATWG.HTML.StringAttribute {
    static var attribute: String { "quoted" }
    let rawValue: String

    init(value: String) { self.rawValue = "'\(value)'" }
}

@Suite struct `WHATWG.HTML.Laws Tests` {
    typealias Laws = WHATWG.HTML.Laws
}

extension `WHATWG.HTML.Laws Tests` {

    @available(*, deprecated)
    @Test func `every element keeps every law`() {
        func check<Element: WHATWG.HTML.Element>(_ type: Element.Type) {
            #expect(Laws.reads(tagOf: type), "\(type)")
            #expect(Laws.categories(of: type), "\(type)")
            #expect(Laws.content(of: type), "\(type)")
        }
        for type in elements { check(type) }
    }

    @available(*, deprecated)
    @Test func `every boolean attribute keeps every law`() {
        func check<Attribute: WHATWG.HTML.BooleanAttribute>(_ type: Attribute.Type) {
            #expect(Laws.boolean(type), "\(type)")
            for value in [true, false] {
                #expect(Laws.reads(Attribute(rawValue: value)), "\(type)")
                #expect(Laws.equality(Attribute(rawValue: value), Attribute(rawValue: true)), "\(type)")
            }
        }
        for type in booleans { check(type) }
    }

    @available(*, deprecated)
    @Test(arguments: texts)
    func `every string attribute keeps every law`(_ text: String) {
        func check<Attribute: WHATWG.HTML.StringAttribute>(_ type: Attribute.Type) {
            #expect(Laws.string(type, from: text), "\(type)")
            #expect(Laws.reads(Attribute(value: text)), "\(type)")
            for other in texts {
                #expect(Laws.equality(Attribute(value: text), Attribute(value: other)), "\(type)")
            }
        }
        for type in strings { check(type) }
    }

    @Test func `every other attribute keeps every law`() {
        func check(_ attribute: some WHATWG.HTML.Attribute) {
            #expect(Laws.reads(attribute), "\(attribute)")
            #expect(Laws.equality(attribute, attribute), "\(attribute)")
        }
        for attribute in others { check(attribute) }
    }

    @Test func `a tag the tokenizer does not read back breaks the tag law`() {
        #expect(!Laws.reads(tagOf: Card.self))
    }

    @Test func `a phrasing element outside flow content and an embedded one outside phrasing content break categories`() {
        #expect(!Laws.categories(of: Card.self))
        #expect(!Laws.categories(of: Embedding.self))
    }

    @Test func `a void element with content and a transparent one with its own model break content`() {
        #expect(!Laws.content(of: Embedding.self))
        #expect(!Laws.content(of: Link.self))
    }

    @Test func `a name the tokenizer splits breaks the attribute law`() {
        #expect(!Laws.reads(Spaced()))
    }

    @Test func `equal attributes written apart break equality`() {
        #expect(!Laws.equality(Labelled(id: 1, serialized: "a"), Labelled(id: 1, serialized: "b")))
    }

    @Test func `a boolean attribute written the same for both values breaks the boolean law`() {
        #expect(!Laws.boolean(Silent.self))
    }

    @Test func `a string attribute that changes what it wrote breaks the string law`() {
        #expect(!Laws.string(Quoted.self, from: "a"))
    }
}
