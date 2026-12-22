#if Render
    #if (os(macOS) || os(Linux)) && !DEBUG
        import Benchmark
        import WHATWG_HTML_Render
        import IETF_RFC_8259
        import Testing
        import WHATWG_HTML

        extension Allocations {
            static let elementAbbreviation = WHATWG.HTML.Abbreviation.Element()
            static let elementAddress = WHATWG.HTML.Address.Element()
            static let elementAnchor = WHATWG.HTML.Anchor.Element()
            static let elementArea = WHATWG.HTML.Area.Element()
            static let elementArticle = WHATWG.HTML.Article.Element()
            static let elementAside = WHATWG.HTML.Aside.Element()
            static let elementAudio = WHATWG.HTML.Audio.Element()
            static let elementB = WHATWG.HTML.B.Element()
            static let elementBR = WHATWG.HTML.BR.Element()
            static let elementBase = WHATWG.HTML.Base.Element(href: "/")
            static let elementBidirectionalIsolate = WHATWG.HTML.BidirectionalIsolate.Element()
            static let elementBidirectionalTextOverride = WHATWG.HTML.BidirectionalTextOverride.Element(dir: .ltr)
            static let elementBlockQuote = WHATWG.HTML.BlockQuote.Element()
            static let elementBody = WHATWG.HTML.Body.Element()
            static let elementButton = WHATWG.HTML.Button.Element()
            static let elementCanvas = WHATWG.HTML.Canvas.Element()
            static let elementCaption = WHATWG.HTML.Caption.Element()
            static let elementCenter = WHATWG.HTML.Center.Element()
            static let elementCite = WHATWG.HTML.Cite.Element()
            static let elementCode = WHATWG.HTML.Code.Element()
            static let elementContentDivision = WHATWG.HTML.ContentDivision.Element()
            static let elementContentSpan = WHATWG.HTML.ContentSpan.Element()
            static let elementContentTemplate = WHATWG.HTML.ContentTemplate.Element()
            static let elementData = WHATWG.HTML.Data.Element(value: "1")
            static let elementDataList = WHATWG.HTML.DataList.Element()
            static let elementDefinition = WHATWG.HTML.Definition.Element()
            static let elementDel = WHATWG.HTML.Del.Element()
            static let elementDescriptionDetails = WHATWG.HTML.DescriptionDetails.Element()
            static let elementDescriptionList = WHATWG.HTML.DescriptionList.Element()
            static let elementDescriptionTerm = WHATWG.HTML.DescriptionTerm.Element()
            static let elementDetails = WHATWG.HTML.Details.Element()
            static let elementDialog = WHATWG.HTML.Dialog.Element()
            static let elementDisclosureSummary = WHATWG.HTML.DisclosureSummary.Element()
            static let elementEmbed = WHATWG.HTML.Embed.Element()
            static let elementEmphasis = WHATWG.HTML.Emphasis.Element()
            static let elementExternalObject = WHATWG.HTML.ExternalObject.Element()
            static let elementFencedFrame = WHATWG.HTML.FencedFrame.Element()
            static let elementFieldSet = WHATWG.HTML.FieldSet.Element()
            static let elementFigure = WHATWG.HTML.Figure.Element()
            static let elementFigureCaption = WHATWG.HTML.FigureCaption.Element()
            static let elementFooter = WHATWG.HTML.Footer.Element()
            static let elementForm = WHATWG.HTML.Form.Element()
            static let elementFrame = WHATWG.HTML.Frame.Element()
            static let elementH1 = WHATWG.HTML.H1.Element()
            static let elementH2 = WHATWG.HTML.H2.Element()
            static let elementH3 = WHATWG.HTML.H3.Element()
            static let elementH4 = WHATWG.HTML.H4.Element()
            static let elementH5 = WHATWG.HTML.H5.Element()
            static let elementH6 = WHATWG.HTML.H6.Element()
            static let elementHead = WHATWG.HTML.Head.Element()
            static let elementHeader = WHATWG.HTML.Header.Element()
            static let elementHeadingGroup = WHATWG.HTML.HeadingGroup.Element()
            static let elementHtmlRoot = WHATWG.HTML.HtmlRoot.Element()
            static let elementIdiomaticText = WHATWG.HTML.IdiomaticText.Element()
            static let elementImage = WHATWG.HTML.Image.Element()
            static let elementInlineFrame = WHATWG.HTML.InlineFrame.Element()
            static let elementInlineQuotation = WHATWG.HTML.InlineQuotation.Element()
            static let elementInput = WHATWG.HTML.Input.Element(type: .checkbox(WHATWG.HTML.Input.Element.Checkbox()))
            static let elementInsertedText = WHATWG.HTML.InsertedText.Element()
            static let elementKeyboardInput = WHATWG.HTML.KeyboardInput.Element()
            static let elementLabel = WHATWG.HTML.Label.Element()
            static let elementLegend = WHATWG.HTML.Legend.Element()
            static let elementLineBreakOpportunity = WHATWG.HTML.LineBreakOpportunity.Element()
            static let elementLink = WHATWG.HTML.Link.Element()
            static let elementListItem = WHATWG.HTML.ListItem.Element()
            static let elementMain = WHATWG.HTML.Main.Element()
            static let elementMap = WHATWG.HTML.Map.Element()
            static let elementMark = WHATWG.HTML.Mark.Element()
            static let elementMenu = WHATWG.HTML.Menu.Element()
            static let elementMeta = WHATWG.HTML.Meta.Element()
            static let elementMeter = WHATWG.HTML.Meter.Element(value: 0.5)
            static let elementNavigationSection = WHATWG.HTML.NavigationSection.Element()
            static let elementNoscript = WHATWG.HTML.Noscript.Element()
            static let elementOption = WHATWG.HTML.Option.Element(value: "a")
            static let elementOptionGroup = WHATWG.HTML.OptionGroup.Element()
            static let elementOrderedList = WHATWG.HTML.OrderedList.Element()
            static let elementOutput = WHATWG.HTML.Output.Element()
            static let elementParagraph = WHATWG.HTML.Paragraph.Element()
            static let elementPicture = WHATWG.HTML.Picture.Element()
            static let elementPreformattedText = WHATWG.HTML.PreformattedText.Element()
            static let elementProgressIndicator = WHATWG.HTML.ProgressIndicator.Element()
            static let elementRuby = WHATWG.HTML.Ruby.Element()
            static let elementRubyBase = WHATWG.HTML.RubyBase.Element()
            static let elementRubyParenthesis = WHATWG.HTML.RubyParenthesis.Element()
            static let elementRubyText = WHATWG.HTML.RubyText.Element()
            static let elementRubyTextContainer = WHATWG.HTML.RubyTextContainer.Element()
            static let elementSamp = WHATWG.HTML.Samp.Element()
            static let elementSearch = WHATWG.HTML.Search.Element()
            static let elementSection = WHATWG.HTML.Section.Element()
            static let elementSelect = WHATWG.HTML.Select.Element()
            static let elementSmall = WHATWG.HTML.Small.Element()
            static let elementSource = WHATWG.HTML.Source.Element()
            static let elementStrikethrough = WHATWG.HTML.Strikethrough.Element()
            static let elementStrongImportance = WHATWG.HTML.StrongImportance.Element()
            static let elementStyle = WHATWG.HTML.Style.Element()
            static let elementSubscript = WHATWG.HTML.Subscript.Element()
            static let elementSuperscript = WHATWG.HTML.Superscript.Element()
            static let elementTable = WHATWG.HTML.Table.Element()
            static let elementTableBody = WHATWG.HTML.TableBody.Element()
            static let elementTableColumn = WHATWG.HTML.TableColumn.Element()
            static let elementTableColumnGroup = WHATWG.HTML.TableColumnGroup.Element()
            static let elementTableDataCell = WHATWG.HTML.TableDataCell.Element()
            static let elementTableFoot = WHATWG.HTML.TableFoot.Element()
            static let elementTableHead = WHATWG.HTML.TableHead.Element()
            static let elementTableHeader = WHATWG.HTML.TableHeader.Element()
            static let elementTableRow = WHATWG.HTML.TableRow.Element()
            static let elementTeletypeText = WHATWG.HTML.TeletypeText.Element()
            static let elementTextarea = WHATWG.HTML.Textarea.Element()
            static let elementThematicBreak = WHATWG.HTML.ThematicBreak.Element()
            static let elementTime = WHATWG.HTML.Time.Element()
            static let elementTitle = WHATWG.HTML.Title.Element()
            static let elementTrack = WHATWG.HTML.Track.Element(src: "/a.vtt")
            static let elementUnarticulatedAnnotation = WHATWG.HTML.UnarticulatedAnnotation.Element()
            static let elementUnorderedList = WHATWG.HTML.UnorderedList.Element()
            static let elementVariable = WHATWG.HTML.Variable.Element()
            static let elementVideo = WHATWG.HTML.Video.Element()
            static let elementWebComponentSlot = WHATWG.HTML.WebComponentSlot.Element()
            static let scriptElement = WHATWG.HTML.Script.Element()
            static let json = IETF.RFC.`8259`.Value.string("a<b")

            @Test
            func `WHATWG.HTML.Abbreviation.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Abbreviation.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementAbbreviation { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Address.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Address.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementAddress { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Anchor.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Anchor.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementAnchor { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Area.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Area.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementArea.body)
                }
            }

            @Test
            func `WHATWG.HTML.Article.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Article.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementArticle { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Aside.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Aside.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementAside { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Audio.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Audio.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementAudio { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.B.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.B.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementB { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.BR.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.BR.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementBR.body)
                }
            }

            @Test
            func `WHATWG.HTML.Base.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Base.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementBase { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.BidirectionalIsolate.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.BidirectionalIsolate.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementBidirectionalIsolate { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.BidirectionalTextOverride.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.BidirectionalTextOverride.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementBidirectionalTextOverride { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.BlockQuote.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.BlockQuote.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementBlockQuote { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Body.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Body.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementBody { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Button.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Button.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementButton { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Canvas.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Canvas.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementCanvas { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Caption.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Caption.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementCaption { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Center.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Center.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementCenter { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Cite.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Cite.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementCite { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Code.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Code.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementCode { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ContentDivision.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ContentDivision.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementContentDivision { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ContentSpan.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ContentSpan.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementContentSpan { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ContentTemplate.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ContentTemplate.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementContentTemplate { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Data.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Data.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementData { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.DataList.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.DataList.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDataList { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Definition.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Definition.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDefinition { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Del.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Del.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDel { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.DescriptionDetails.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.DescriptionDetails.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDescriptionDetails { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.DescriptionList.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.DescriptionList.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDescriptionList { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.DescriptionTerm.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.DescriptionTerm.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDescriptionTerm { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Details.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Details.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDetails { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Dialog.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Dialog.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDialog { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.DisclosureSummary.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.DisclosureSummary.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementDisclosureSummary { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Embed.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Embed.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementEmbed { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Emphasis.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Emphasis.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementEmphasis { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ExternalObject.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ExternalObject.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementExternalObject { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.FencedFrame.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.FencedFrame.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFencedFrame { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.FieldSet.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.FieldSet.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFieldSet { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Figure.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Figure.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFigure { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.FigureCaption.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.FigureCaption.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFigureCaption { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Footer.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Footer.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFooter { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Form.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Form.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementForm { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Frame.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Frame.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementFrame { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H1.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H1.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH1 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H2.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H2.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH2 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H3.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H3.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH3 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H4.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H4.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH4 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H5.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H5.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH5 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.H6.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.H6.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementH6 { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Head.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Head.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementHead { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Header.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Header.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementHeader { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.HeadingGroup.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.HeadingGroup.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementHeadingGroup { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.HtmlRoot.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.HtmlRoot.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementHtmlRoot { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.IdiomaticText.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.IdiomaticText.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementIdiomaticText { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Image.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Image.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementImage.body)
                }
            }

            @Test
            func `WHATWG.HTML.InlineFrame.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.InlineFrame.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementInlineFrame { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.InlineQuotation.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.InlineQuotation.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementInlineQuotation { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Input.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Input.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementInput.body)
                }
            }

            @Test
            func `WHATWG.HTML.InsertedText.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.InsertedText.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementInsertedText { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.KeyboardInput.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.KeyboardInput.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementKeyboardInput { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Label.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Label.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementLabel { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Legend.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Legend.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementLegend { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.LineBreakOpportunity.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.LineBreakOpportunity.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementLineBreakOpportunity.body)
                }
            }

            @Test
            func `WHATWG.HTML.Link.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Link.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementLink.body)
                }
            }

            @Test
            func `WHATWG.HTML.ListItem.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ListItem.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementListItem { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Main.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Main.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementMain { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Map.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Map.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementMap { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Mark.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Mark.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementMark { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Menu.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Menu.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementMenu { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Meta.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Meta.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementMeta.body)
                }
            }

            @Test
            func `WHATWG.HTML.Meter.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Meter.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementMeter { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.NavigationSection.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.NavigationSection.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementNavigationSection { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Noscript.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Noscript.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementNoscript { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Option.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Option.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementOption { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Option.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Option.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementOption.body)
                }
            }

            @Test
            func `WHATWG.HTML.OptionGroup.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.OptionGroup.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementOptionGroup { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.OrderedList.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.OrderedList.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementOrderedList { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Output.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Output.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementOutput { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Paragraph.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Paragraph.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementParagraph { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Picture.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Picture.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementPicture { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.PreformattedText.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.PreformattedText.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementPreformattedText { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ProgressIndicator.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.ProgressIndicator.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementProgressIndicator { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Ruby.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Ruby.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementRuby { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.RubyBase.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.RubyBase.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementRubyBase { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.RubyParenthesis.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.RubyParenthesis.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementRubyParenthesis { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.RubyText.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.RubyText.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementRubyText { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.RubyTextContainer.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.RubyTextContainer.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementRubyTextContainer { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Samp.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Samp.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSamp { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Search.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Search.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSearch { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Section.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Section.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSection { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Select.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Select.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSelect { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Small.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Small.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSmall { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Source.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Source.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementSource.body)
                }
            }

            @Test
            func `WHATWG.HTML.Strikethrough.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Strikethrough.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementStrikethrough { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.StrongImportance.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.StrongImportance.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementStrongImportance { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Style.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Style.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementStyle { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Subscript.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Subscript.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSubscript { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Superscript.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Superscript.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementSuperscript { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Table.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Table.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTable { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableBody.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableBody.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableBody { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableColumn.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableColumn.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableColumn { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableColumnGroup.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableColumnGroup.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableColumnGroup { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableDataCell.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableDataCell.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableDataCell { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableFoot.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableFoot.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableFoot { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableHead.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableHead.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableHead { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableHeader.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableHeader.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableHeader { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TableRow.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TableRow.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTableRow { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.TeletypeText.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.TeletypeText.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTeletypeText { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Textarea.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Textarea.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTextarea { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.ThematicBreak.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.ThematicBreak.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementThematicBreak.body)
                }
            }

            @Test
            func `WHATWG.HTML.Time.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Time.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTime { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Title.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Title.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementTitle { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Track.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Track.Element.body", expected: 0) {
                    Benchmark.consume(Self.elementTrack.body)
                }
            }

            @Test
            func `WHATWG.HTML.UnarticulatedAnnotation.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.UnarticulatedAnnotation.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementUnarticulatedAnnotation { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.UnorderedList.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.UnorderedList.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementUnorderedList { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Variable.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Variable.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementVariable { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Video.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Video.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementVideo { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.WebComponentSlot.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.WebComponentSlot.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.elementWebComponentSlot { WHATWG.HTML.Empty() })
                }
            }

            @Test
            func `WHATWG.HTML.Script.Element.callAsFunction(_:) makes no allocation`() {
                Self.record("WHATWG.HTML.Script.Element.callAsFunction(_:)", expected: 0) {
                    Benchmark.consume(Self.scriptElement())
                }
            }

            @Test
            func `WHATWG.HTML.Script.Element.body makes no allocation`() {
                Self.record("WHATWG.HTML.Script.Element.body", expected: 0) {
                    Benchmark.consume(Self.scriptElement.body)
                }
            }

            @Test
            func `WHATWG.HTML.Script.Element.Filled.body makes no allocation`() {
                Self.record("WHATWG.HTML.Script.Element.Filled.body", expected: 0) {
                    Benchmark.consume(Self.scriptElement().body)
                }
            }

            @Test
            func `WHATWG.HTML.Script.Element.callAsFunction(json:) makes at most 3 allocations, 2 in the JSON encoder`() {
                Self.record("WHATWG.HTML.Script.Element.callAsFunction(json:)", expected: 3) {
                    Benchmark.consume(Self.scriptElement(json: Self.json))
                }
            }

            @Test
            func `WHATWG.HTML.Script.Text.init(json:) makes at most 3 allocations, 2 in the JSON encoder`() {
                Self.record("WHATWG.HTML.Script.Text.init(json:)", expected: 3) {
                    Benchmark.consume(WHATWG.HTML.Script.Text(json: Self.json))
                }
            }
        }
    #endif
#endif
