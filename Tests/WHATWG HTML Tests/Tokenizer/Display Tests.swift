import Testing
import WHATWG_HTML
import WHATWG_HTML_Tokenizer

@Suite struct `Display Tests` {

    typealias Tag = WHATWG.HTML.Token.Tag

    func display(_ html: String) -> [Tag.Display] {
        WHATWG.HTML.Tokenizer(html).compactMap { token in
            if case .start(let tag) = token { tag.display } else { nil }
        }
    }

    @Test func `flow, section, list and table elements render as blocks`() {
        #expect(display("<p><div><h2><li><td><option><figcaption>").allSatisfy { $0 == .block })
    }

    @Test func `phrasing elements render inline`() {
        #expect(display("<span><a><strong><em><b><i><img><label><button>").allSatisfy { $0 == .inline })
    }

    @Test func `a br is a line break`() {
        #expect(display("<br>") == [.lineBreak])
    }

    @Test func `hidden elements and the hidden attribute render nothing`() {
        #expect(display("<script><style><template><title><noscript>").allSatisfy { $0 == .none })
        #expect(display(#"<span hidden><input type="hidden"><div hidden="until-found">"#) == [.none, .none, .block])
    }
}
