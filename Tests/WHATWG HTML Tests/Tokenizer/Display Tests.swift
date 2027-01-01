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

    @Test(.tags(.`section flow-content-3`, .`section sections-and-headings`, .`section lists`, .`section tables-2`, .`section the-select-element-2`))
    func `flow, section, list and table elements render as blocks`() {
        #expect(display("<p><div><h2><li><td><option><figcaption>").allSatisfy { $0 == .block })
    }

    @Test(.tags(.`section phrasing-content-3`)) func `phrasing elements render inline`() {
        #expect(display("<span><a><strong><em><b><i><img><label><button>").allSatisfy { $0 == .inline })
    }

    @Test(.tags(.`section phrasing-content-3`)) func `a br is a line break`() {
        #expect(display("<br>") == [.lineBreak])
    }

    @Test(.tags(.`section hidden-elements`)) func `hidden elements and the hidden attribute render nothing`() {
        #expect(display("<script><style><template><title><noscript>").allSatisfy { $0 == .none })
        #expect(display(#"<span hidden><input type="hidden"><div hidden="until-found">"#) == [.none, .none, .block])
    }
}
