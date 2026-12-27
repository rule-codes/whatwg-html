#if Tree
    public import WHATWG_DOM
    public import WHATWG_DOM_Forest
    public import WHATWG_HTML
    public import WHATWG_HTML_Tokenizer

    extension WHATWG.HTML.Parser {

        public enum Foreign {}
    }

    extension WHATWG.HTML.Parser.Foreign {

        public static func element(_ name: String, in namespace: WHATWG.DOM.Namespace?) -> String {
            namespace == .svg ? elements[name] ?? name : name
        }

        public static func attribute(
            _ attribute: WHATWG.HTML.Token.Attribute,
            in namespace: WHATWG.DOM.Namespace?
        ) -> WHATWG.DOM.Attribute {
            let name =
                switch (namespace, attribute.name) {
                case (_, "xmlns"): WHATWG.DOM.Name(local: "xmlns", namespace: .xmlns)
                case (_, "xmlns:xlink"): WHATWG.DOM.Name(local: "xlink", prefix: "xmlns", namespace: .xmlns)
                case (_, "xml:lang"): WHATWG.DOM.Name(local: "lang", prefix: "xml", namespace: .xml)
                case (_, "xml:space"): WHATWG.DOM.Name(local: "space", prefix: "xml", namespace: .xml)

                case (_, "xlink:actuate"), (_, "xlink:arcrole"), (_, "xlink:href"), (_, "xlink:role"), (_, "xlink:show"),
                    (_, "xlink:title"), (_, "xlink:type"):
                    WHATWG.DOM.Name(local: String(attribute.name.dropFirst(6)), prefix: "xlink", namespace: .xlink)

                case (.mathml, "definitionurl"): WHATWG.DOM.Name(local: "definitionURL")
                case (.svg, let name): WHATWG.DOM.Name(local: attributes[name] ?? name)
                case (_, let name): WHATWG.DOM.Name(local: name)
                }
            return WHATWG.DOM.Attribute(name, attribute.value)
        }

        static let elements = lowered([
            "altGlyph", "altGlyphDef", "altGlyphItem", "animateColor", "animateMotion",
            "animateTransform", "clipPath", "feBlend", "feColorMatrix", "feComponentTransfer",
            "feComposite", "feConvolveMatrix", "feDiffuseLighting", "feDisplacementMap",
            "feDistantLight", "feDropShadow", "feFlood", "feFuncA", "feFuncB", "feFuncG", "feFuncR",
            "feGaussianBlur", "feImage", "feMerge", "feMergeNode", "feMorphology", "feOffset",
            "fePointLight", "feSpecularLighting", "feSpotLight", "feTile", "feTurbulence",
            "foreignObject", "glyphRef", "linearGradient", "radialGradient", "textPath",
        ])

        static let attributes = lowered([
            "attributeName", "attributeType", "baseFrequency", "baseProfile", "calcMode",
            "clipPathUnits", "diffuseConstant", "edgeMode", "filterUnits", "glyphRef",
            "gradientTransform", "gradientUnits", "kernelMatrix", "kernelUnitLength", "keyPoints",
            "keySplines", "keyTimes", "lengthAdjust", "limitingConeAngle", "markerHeight",
            "markerUnits", "markerWidth", "maskContentUnits", "maskUnits", "numOctaves",
            "pathLength", "patternContentUnits", "patternTransform", "patternUnits", "pointsAtX",
            "pointsAtY", "pointsAtZ", "preserveAlpha", "preserveAspectRatio", "primitiveUnits",
            "refX", "refY", "repeatCount", "repeatDur", "requiredExtensions", "requiredFeatures",
            "specularConstant", "specularExponent", "spreadMethod", "startOffset", "stdDeviation",
            "stitchTiles", "surfaceScale", "systemLanguage", "tableValues", "targetX", "targetY",
            "textLength", "viewBox", "viewTarget", "xChannelSelector", "yChannelSelector",
            "zoomAndPan",
        ])

        private static func lowered(_ names: [String]) -> [String: String] {
            names.reduce(into: [:]) { lowered, name in lowered[name.lowercased()] = name }
        }
    }
#endif
