#if Render
    public import IETF_RFC_5646
    public import Renderer
    public import Renderer_Document
    public import WHATWG_HTML

    extension WHATWG.HTML {
        public protocol View: Renderer.Document.View where Body: WHATWG.HTML.View {
            @WHATWG.HTML.Builder var body: Body { get }
        }
    }

    extension WHATWG.HTML.View where Body == Never {

        static var unrendered: Never {
            fatalError("Body is Never and must not be accessed.")
        }
    }

    extension WHATWG.HTML.View {

        public func attribute(_ name: String, _ value: String? = "") -> WHATWG.HTML._Attributes<Self> {
            var attributes = WHATWG.HTML.Context.Attributes()
            if let value {
                attributes[name] = value
            }
            return WHATWG.HTML._Attributes(content: self, attributes: attributes)
        }
    }

    extension CustomStringConvertible where Self: WHATWG.HTML.View {
        public var description: String {
            do throws(WHATWG.HTML.Render.Configuration.Error) {
                return try String(self)
            } catch {
                return ""
            }
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func abbr(
            _ value: WHATWG.HTML.Abbr.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func accept(
            _ value: WHATWG.HTML.Accept.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }

        @discardableResult
        package func accept(
            _ fileTypes: WHATWG.HTML.Accept.Attribute.FileType?...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.accept(WHATWG.HTML.Accept.Attribute(fileTypes.compactMap { $0 }))
        }

        @discardableResult
        package func accept(
            _ fileTypes: [WHATWG.HTML.Accept.Attribute.FileType?]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.accept(WHATWG.HTML.Accept.Attribute(fileTypes.compactMap { $0 }))
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func acceptCharset(
            _ value: WHATWG.HTML.AcceptCharset.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func action(
            _ value: WHATWG.HTML.Action.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func allow(
            _ value: WHATWG.HTML.Allow.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func allowfullscreen(
            _ value: WHATWG.HTML.Allowfullscreen.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func alt(
            _ value: WHATWG.HTML.Alt.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func `as`(
            _ value: WHATWG.HTML.As.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func async(
            _ value: WHATWG.HTML.Async.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func attributionSrc(
            _ value: WHATWG.HTML.AttributionSrc.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func autocomplete(
            _ value: WHATWG.HTML.Autocomplete.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func autoplay(
            _ value: WHATWG.HTML.Autoplay.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func behavior(
            _ value: WHATWG.HTML.Behavior.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func blocking(
            _ value: WHATWG.HTML.Blocking.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.Button.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.Button.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func capture(
            _ value: WHATWG.HTML.Capture.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func charset(
            _ value: WHATWG.HTML.CharSet.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        package var checked: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Checked.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func checked(_ value: WHATWG.HTML.Checked.Attribute?) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func cite(
            _ value: WHATWG.HTML.Cite.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func colspan(
            _ value: WHATWG.HTML.ColSpan.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func color(
            _ value: WHATWG.HTML.Color.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func cols(
            _ value: WHATWG.HTML.Cols.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    @available(*, deprecated)
    extension WHATWG.HTML.View {

        @discardableResult
        package func compact(
            _ value: WHATWG.HTML.Compact.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func content(
            _ value: WHATWG.HTML.Content.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func controls(
            _ value: WHATWG.HTML.Controls.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func controlsList(
            _ value: WHATWG.HTML.ControlsList.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func crossorigin(
            _ value: WHATWG.HTML.Crossorigin.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func dateTime(
            _ value: WHATWG.HTML.DateTime.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func `default`(
            _ value: WHATWG.HTML.Default.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func `defer`(
            _ value: WHATWG.HTML.Defer.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func direction(
            _ value: WHATWG.HTML.Direction.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        package func dirname(
            _ value: WHATWG.HTML.Dirname.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func disablePictureInPicture(
            _ value: WHATWG.HTML.DisablePictureInPicture.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func disableRemotePlayback(
            _ value: WHATWG.HTML.DisableRemotePlayback.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        package var disabled: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Disabled.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func disabled(_ value: WHATWG.HTML.Disabled.Attribute?) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func download(
            _ value: WHATWG.HTML.Download.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func elementtiming(
            _ value: WHATWG.HTML.Elementtiming.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }

        @discardableResult
        package func elementtiming(
            category: WHATWG.HTML.Elementtiming.Attribute.Category,
            name: String,
            separator: String = "-"
        ) -> WHATWG.HTML._Attributes<Self> {
            self.elementtiming(
                WHATWG.HTML.Elementtiming.Attribute(category: category, name: name, separator: separator)
            )
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func EncType(
            _ value: WHATWG.HTML.EncType.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func face(
            _ value: WHATWG.HTML.Face.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func fetchPriority(
            _ value: WHATWG.HTML.FetchPriority.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func size(
            _ value: WHATWG.HTML.Font.Size.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func `for`(
            _ value: WHATWG.HTML.For.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func formAction(
            _ value: WHATWG.HTML.FormAction.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func formEncType(
            _ value: WHATWG.HTML.FormEncType.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func formMethod(
            _ value: WHATWG.HTML.FormMethod.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func formNovalidate(
            _ value: WHATWG.HTML.FormNovalidate.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func formTarget(
            _ value: WHATWG.HTML.FormTarget.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func frameBorder(
            _ value: WHATWG.HTML.FrameBorder.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func autocapitalize(
            _ value: WHATWG.HTML.Autocapitalize.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func autocorrect(
            _ value: WHATWG.HTML.Autocorrect.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        public var autofocus: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Autofocus.Attribute.attribute)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func autofocus(
            _ value: WHATWG.HTML.Autofocus.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func `class`(
            _ names: WHATWG.HTML.Class.Name...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.class(names)
        }

        @discardableResult
        public func `class`(
            _ names: [WHATWG.HTML.Class.Name]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Class.Attribute.attribute, WHATWG.HTML.Class.Attribute(names).serialized)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func contenteditable(
            _ value: WHATWG.HTML.Contenteditable.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Contenteditable.Attribute.attribute, value.serialized)
        }

        public var contenteditable: WHATWG.HTML._Attributes<Self> {
            self.contenteditable(.true)
        }
    }

    extension WHATWG.HTML.View {
        @discardableResult
        public func data(
            _ name: some CustomStringConvertible,
            _ value: some CustomStringConvertible
        ) -> WHATWG.HTML._Attributes<Self> {
            let attribute = WHATWG.HTML.Data.Attribute(name: name, value: value)
            return self.attribute(attribute.attributeName, attribute.serialized)
        }

        @discardableResult
        public func data(
            _ value: WHATWG.HTML.Data.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(value?.attributeName ?? "", value?.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func dir(
            _ value: WHATWG.HTML.Dir.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Dir.Attribute.attribute, value.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func draggable(
            _ value: WHATWG.HTML.Draggable.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Draggable.Attribute.attribute, value.serialized)
        }

        public var draggable: WHATWG.HTML._Attributes<Self> {
            self.draggable(.true)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func enterkeyhint(
            _ value: WHATWG.HTML.Enterkeyhint.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Enterkeyhint.Attribute.attribute, value.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func exportparts(
            _ parts: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Exportparts.Attribute.attribute, parts.joined(separator: ", "))
        }

        @discardableResult
        public func exportparts(
            _ parts: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.exportparts(parts)
        }

        @discardableResult
        public func exportparts(
            _ mappings: [WHATWG.HTML.Exportparts.Attribute.PartMapping]
        ) -> WHATWG.HTML._Attributes<Self> {
            let value = mappings.map { mapping in
                guard mapping.originalName == mapping.exposedName else {
                    return "\(mapping.originalName):\(mapping.exposedName)"
                }
                return mapping.originalName
            }.joined(separator: ", ")

            return self.attribute(WHATWG.HTML.Exportparts.Attribute.attribute, value)
        }

        @discardableResult
        public func exportparts(
            _ attribute: WHATWG.HTML.Exportparts.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Exportparts.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func hidden(
            _ hidden: WHATWG.HTML.Hidden.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Hidden.Attribute.attribute)
        }

        @discardableResult
        public func hidden() -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Hidden.Attribute.attribute)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func id(
            _ id: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Id.Attribute.attribute, id)
        }

        @discardableResult
        public func id(
            _ id: WHATWG.HTML.Id.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: id)
        }
    }

    extension WHATWG.HTML.View {

        public var inert: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Inert.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func inert(_ value: WHATWG.HTML.Inert.Attribute?) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func inputmode(
            _ mode: WHATWG.HTML.Inputmode.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: mode)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func `is`(
            _ value: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Is.Attribute.attribute, WHATWG.HTML.Is.Attribute(value).serialized)
        }

        @discardableResult
        public func `is`(
            _ value: WHATWG.HTML.Is.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Is.Attribute.attribute, value.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func itemid(
            _ identifier: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(
                WHATWG.HTML.Itemid.Attribute.attribute,
                WHATWG.HTML.Itemid.Attribute(identifier).serialized
            )
        }

        @discardableResult
        public func itemid(
            _ value: WHATWG.HTML.Itemid.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemid.Attribute.attribute, value.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func itemprop(
            _ propertyName: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, propertyName)
        }

        @discardableResult
        public func itemprop(
            _ propertyNames: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, propertyNames.joined(separator: " "))
        }

        @discardableResult
        public func itemprop(
            _ propertyNames: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.itemprop(propertyNames)
        }

        @discardableResult
        public func itemprop(
            _ attribute: WHATWG.HTML.Itemprop.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemprop.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func itemref(
            _ id: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, id)
        }

        @discardableResult
        public func itemref(
            _ ids: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, ids.joined(separator: " "))
        }

        @discardableResult
        public func itemref(
            _ ids: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.itemref(ids)
        }

        @discardableResult
        public func itemref(
            _ attribute: WHATWG.HTML.Itemref.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemref.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        public var itemscope: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemscope.Attribute.attribute)
        }

        @discardableResult
        public func itemscope(
            _ value: WHATWG.HTML.Itemscope.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func itemtype(
            _ value: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, value)
        }

        @discardableResult
        public func itemtype(
            _ values: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, values.joined(separator: " "))
        }

        @discardableResult
        public func itemtype(
            _ values: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.itemtype(values)
        }

        @discardableResult
        public func itemtype(
            _ attribute: WHATWG.HTML.Itemtype.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Itemtype.Attribute.attribute, attribute.serialized)
        }

        @discardableResult
        public func itemtype(
            schemaOrg type: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.itemtype(WHATWG.HTML.Itemtype.Attribute(schemaOrg: type))
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func lang(
            _ language: IETF.RFC.`5646`.Tag
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Lang.Attribute.attribute, language.value)
        }

        @discardableResult
        public func lang(
            _ attribute: WHATWG.HTML.Lang.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Lang.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func nonce(
            _ attribute: WHATWG.HTML.Nonce.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: attribute)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func part(
            _ partName: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Part.Attribute.attribute, partName)
        }

        @discardableResult
        public func part(
            _ partNames: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Part.Attribute.attribute, partNames.joined(separator: " "))
        }

        @discardableResult
        public func part(
            _ partNames: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.part(partNames)
        }

        @discardableResult
        public func part(
            _ attribute: WHATWG.HTML.Part.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Part.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func popover() -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Popover.Attribute.attribute, "")
        }

        @discardableResult
        public func popover(
            _ type: WHATWG.HTML.Popover.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Popover.Attribute.attribute, type.serialized)
        }

        @discardableResult
        public func popover(
            _ value: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Popover.Attribute.attribute, value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func popovertarget(
            _ id: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.PopoverTarget.Attribute.attribute, id)
        }

        @discardableResult
        public func popovertarget(
            _ attribute: WHATWG.HTML.PopoverTarget.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: attribute)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func popovertargetaction(
            _ action: WHATWG.HTML.PopoverTargetAction.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.PopoverTargetAction.Attribute.attribute, action?.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func slot(
            _ name: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Slot.Attribute.attribute, name)
        }

        @discardableResult
        public func slot(
            _ attribute: WHATWG.HTML.Slot.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Slot.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func spellcheck(
            _ attribute: WHATWG.HTML.Spellcheck.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: attribute)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func style(
            _ attribute: WHATWG.HTML.Style.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Style.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func tabindex(
            _ value: some BinaryInteger
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Tabindex.Attribute.attribute, String(value))
        }

        @discardableResult
        public func tabindex(
            _ attribute: WHATWG.HTML.Tabindex.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Tabindex.Attribute.attribute, attribute.serialized)
        }

        @discardableResult
        public func notTabbable() -> WHATWG.HTML._Attributes<Self> {
            self.tabindex(WHATWG.HTML.Tabindex.Attribute.notTabbable)
        }

        @discardableResult
        public func tabbableInDocumentOrder() -> WHATWG.HTML._Attributes<Self> {
            self.tabindex(WHATWG.HTML.Tabindex.Attribute.inDocumentOrder)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func title(
            _ value: String
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Title.Attribute.attribute, value)
        }

        @discardableResult
        public func title(
            lines: [String]
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Title.Attribute.attribute, lines.joined(separator: "\n"))
        }

        @discardableResult
        public func title(
            lines: String...
        ) -> WHATWG.HTML._Attributes<Self> {
            self.title(lines: lines)
        }

        @discardableResult
        public func title(
            _ attribute: WHATWG.HTML.Title.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: attribute)
        }

        @discardableResult
        public func noTitle() -> WHATWG.HTML._Attributes<Self> {
            self.title(WHATWG.HTML.Title.Attribute.empty)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func translate(
            _ attribute: WHATWG.HTML.Translate.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Translate.Attribute.attribute, attribute.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func virtualkeyboardpolicy(
            _ policy: WHATWG.HTML.Virtualkeyboardpolicy.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Virtualkeyboardpolicy.Attribute.attribute, policy.serialized)
        }

        @discardableResult
        public func autoKeyboard() -> WHATWG.HTML._Attributes<Self> {
            self.virtualkeyboardpolicy(.auto)
        }

        @discardableResult
        public func manualKeyboard() -> WHATWG.HTML._Attributes<Self> {
            self.virtualkeyboardpolicy(.manual)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func writingsuggestions(
            _ attribute: WHATWG.HTML.Writingsuggestions.Attribute
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Writingsuggestions.Attribute.attribute, attribute.serialized)
        }

        @discardableResult
        public func enableWritingSuggestions() -> WHATWG.HTML._Attributes<Self> {
            self.writingsuggestions(WHATWG.HTML.Writingsuggestions.Attribute.true)
        }

        @discardableResult
        public func disableWritingSuggestions() -> WHATWG.HTML._Attributes<Self> {
            self.writingsuggestions(WHATWG.HTML.Writingsuggestions.Attribute.false)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func httpEquiv(
            _ value: WHATWG.HTML.HttpEquiv.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute("http-equiv", value?.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func headers(
            _ value: WHATWG.HTML.Headers.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func height(
            _ value: WHATWG.HTML.Height.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func high(
            _ value: WHATWG.HTML.High.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func href(
            _ value: WHATWG.HTML.Href.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func hreflang(
            _ value: WHATWG.HTML.Hreflang.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func imagesrcset(
            _ value: WHATWG.HTML.ImageSrcSet.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }

        @discardableResult
        package func srcset(
            _ value: WHATWG.HTML.SrcSet.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func sizes(
            _ value: WHATWG.HTML.ImageSizes.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func integrity(
            _ value: WHATWG.HTML.Integrity.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func isMap(
            _ value: WHATWG.HTML.Ismap.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func kind(
            _ value: WHATWG.HTML.Kind.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func label(
            _ value: WHATWG.HTML.Label.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.Link.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.Link.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func list(
            _ value: WHATWG.HTML.List.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.OrderedList.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.OrderedList.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func decoding(
            _ value: WHATWG.HTML.Decoding.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func loading(
            _ value: WHATWG.HTML.Loading.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func loop(
            _ value: WHATWG.HTML.Loop.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func low(
            _ value: WHATWG.HTML.Low.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func marginHeight(
            _ value: WHATWG.HTML.MarginHeight.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func marginWidth(
            _ value: WHATWG.HTML.MarginWidth.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func max(
            _ value: WHATWG.HTML.Max.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func maxlength(
            _ value: WHATWG.HTML.Maxlength.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func media(
            _ value: WHATWG.HTML.Media.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func method(
            _ value: WHATWG.HTML.Method.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func min(
            _ value: WHATWG.HTML.Min.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func minlength(
            _ value: WHATWG.HTML.Minlength.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        package var multiple: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Multiple.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func multiple(_ value: WHATWG.HTML.Multiple.Attribute?) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func muted(
            _ value: WHATWG.HTML.Muted.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func name(
            _ value: WHATWG.HTML.Name.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func name(
            _ value: WHATWG.HTML.Meta.Name.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func property(
            _ value: WHATWG.HTML.Meta.Property.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func noResize(
            _ value: WHATWG.HTML.NoResize.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func nomodule(
            _ value: WHATWG.HTML.Nomodule.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        package var novalidate: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Novalidate.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func novalidate(
            _ value: WHATWG.HTML.Novalidate.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func data(
            _ value: WHATWG.HTML.ExternalObject.Data.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func form(
            _ value: WHATWG.HTML.Id.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute("form", value?.serialized)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.ExternalObject.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.ExternalObject.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func open(
            _ value: WHATWG.HTML.Open.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func optimum(
            _ value: WHATWG.HTML.Optimum.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func pattern(
            _ value: WHATWG.HTML.Pattern.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func ping(
            _ value: WHATWG.HTML.Ping.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func placeholder(
            _ value: WHATWG.HTML.Placeholder.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func playsinline(
            _ value: WHATWG.HTML.Playsinline.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        func popoverTarget(
            _ value: WHATWG.HTML.PopoverTarget.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        func popoverTargetAction(
            _ value: WHATWG.HTML.PopoverTargetAction.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func poster(
            _ value: WHATWG.HTML.Poster.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func preload(
            _ value: WHATWG.HTML.Preload.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        package var readonly: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Readonly.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func readonly(
            _ value: WHATWG.HTML.Readonly.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func referrerPolicy(
            _ value: WHATWG.HTML.ReferrerPolicy.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func rel(
            _ value: WHATWG.HTML.Rel.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        package var required: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Required.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func required(
            _ value: WHATWG.HTML.Required.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func reversed(
            _ value: WHATWG.HTML.Reversed.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func rowspan(
            _ value: WHATWG.HTML.RowSpan.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func rows(
            _ value: WHATWG.HTML.Rows.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func scope(
            _ value: WHATWG.HTML.Scope.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.Script.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.Script.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func scrolling(
            _ value: WHATWG.HTML.Scrolling.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func selected(
            _ value: WHATWG.HTML.Selected.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func shadowRootClonable(
            _ value: WHATWG.HTML.ShadowRootClonable.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func shadowRootDelegatesFocus(
            _ value: WHATWG.HTML.ShadowRootDelegatesFocus.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func shadowRootMode(
            _ value: WHATWG.HTML.ShadowRootMode.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func size(
            _ value: WHATWG.HTML.Size.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func sizes(
            _ value: WHATWG.HTML.Sizes.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func type(
            _ value: WHATWG.HTML.Source.`Type`.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            typealias Value = WHATWG.HTML.Source.`Type`.Attribute
            return self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func span(
            _ value: WHATWG.HTML.Span.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func src(
            _ value: WHATWG.HTML.Src.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func srcLang(
            _ value: WHATWG.HTML.SrcLang.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func start(
            _ value: WHATWG.HTML.Start.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func step(
            _ value: WHATWG.HTML.Step.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func target(
            _ value: WHATWG.HTML.Target.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func target(
            _ value: WHATWG.HTML.FormTarget.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func target(
            form value: WHATWG.HTML.Target.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        public func target(
            anchor value: WHATWG.HTML.Target.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }

        @discardableResult
        public func openInNewTab() -> some WHATWG.HTML.View {
            self.target(anchor: .blank).rel(.noopener)
        }

        @available(
            *,
            deprecated,
            message: "Use openInNewTab() for a new tab without the opener, or target(anchor: .blank) for one with it."
        )
        @discardableResult
        @WHATWG.HTML.Builder
        public func openInNewTab(
            withOpener: Bool
        ) -> some WHATWG.HTML.View {
            let result = self.target(anchor: .blank)

            if withOpener {
                result
            } else {
                result.rel(.noopener)
            }
        }

        @discardableResult
        public func openInParent() -> WHATWG.HTML._Attributes<Self> {
            self.target(anchor: .parent)
        }

        @discardableResult
        public func openInTop() -> WHATWG.HTML._Attributes<Self> {
            self.target(anchor: .top)
        }
    }

    extension WHATWG.HTML.View {

        package var truespeed: WHATWG.HTML._Attributes<Self> {
            self.attribute(WHATWG.HTML.Truespeed.Attribute.attribute)
        }

        @WHATWG.HTML.Builder
        package func truespeed(
            _ value: WHATWG.HTML.Truespeed.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(boolean: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func usemap(
            _ value: WHATWG.HTML.Usemap.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func value<Element: CustomStringConvertible>(
            _ value: WHATWG.HTML.Value.Attribute<Element>?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func width(
            _ value: WHATWG.HTML.Width.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func wrap(
            _ value: WHATWG.HTML.Wrap.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {

        @discardableResult
        package func xmlns(
            _ value: WHATWG.HTML.Xmlns.Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        package func attribute(
            _ value: String,
            _ condition: @autoclosure () -> Bool?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(value, condition() == true ? "" : String?.none)
        }

        package func attribute<Attribute: WHATWG.HTML.BooleanAttribute>(
            boolean value: Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(serialized: value)
        }
    }

    extension WHATWG.HTML.View {
        package func attribute<Attribute: WHATWG.HTML.Attribute>(
            serialized value: Attribute?
        ) -> WHATWG.HTML._Attributes<Self> {
            self.attribute(Attribute.attribute, value?.serialized)
        }
    }
#endif
