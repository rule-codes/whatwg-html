#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.DOM.Element {

        var tag: String {
            switch name.namespace {
            case .html, .svg, .mathml: name.local
            default: name.qualified
            }
        }

        var isVoid: Bool {
            name.namespace == .html && Self.voids.contains(name.local)
        }

        func isRaw(_ scripting: WHATWG.HTML.Scripting) -> Bool {
            guard name.namespace == .html else { return false }
            return switch name.local {
            case "style", "script", "xmp", "iframe", "noembed", "noframes", "plaintext": true
            case "noscript": scripting == .enabled
            default: false
            }
        }

        private static let voids: Set<String> = [
            "area", "base", "basefont", "bgsound", "br", "col", "embed", "frame", "hr", "img", "input", "keygen", "link",
            "meta", "param", "source", "track", "wbr",
        ]
    }
#endif
