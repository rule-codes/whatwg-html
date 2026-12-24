#if Tree
    import WHATWG_DOM
    import WHATWG_DOM_Forest
    import WHATWG_HTML

    extension WHATWG.DOM.Name {

        var isTemplate: Bool {
            namespace == .html && local == "template"
        }

        var serialized: String {
            switch namespace {
            case nil: local
            case .xml: "xml:\(local)"
            case .xmlns: local == "xmlns" ? local : "xmlns:\(local)"
            case .xlink: "xlink:\(local)"
            default: qualified
            }
        }
    }
#endif
