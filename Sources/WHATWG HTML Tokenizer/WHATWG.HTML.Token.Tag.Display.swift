public import WHATWG_HTML

extension WHATWG.HTML.Token.Tag {
    public enum Display: Sendable, Hashable {
        case none
        case inline
        case block
        case lineBreak
    }
}

extension WHATWG.HTML.Token.Tag {
    public var display: Display {
        if let hidden = self[attribute: "hidden"], hidden.lowercased() != "until-found" { return .none }
        if name == "input", self[attribute: "type"]?.lowercased() == "hidden" { return .none }
        if name == "br" { return .lineBreak }
        if Display.hidden.contains(name) { return .none }
        if Display.blocks.contains(name) { return .block }
        return .inline
    }
}

extension WHATWG.HTML.Token.Tag.Display {
    static let hidden: Set<String> = [
        "area", "base", "basefont", "datalist", "head", "link", "meta", "noembed", "noframes", "noscript", "param", "rp",
        "script", "style", "template", "title",
    ]

    static let blocks: Set<String> = [
        "html", "body",
        "address", "blockquote", "center", "dialog", "div", "figure", "figcaption", "footer", "form", "header", "hr",
        "legend", "listing", "main", "p", "plaintext", "pre", "search", "xmp",
        "article", "aside", "h1", "h2", "h3", "h4", "h5", "h6", "hgroup", "nav", "section",
        "dir", "dd", "dl", "dt", "menu", "ol", "ul", "li",
        "table", "caption", "colgroup", "col", "thead", "tbody", "tfoot", "tr", "td", "th",
        "fieldset", "details", "summary", "optgroup", "option",
    ]
}
