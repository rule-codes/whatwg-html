public import WHATWG_HTML

extension WHATWG.HTML {

    @frozen public enum Token: Sendable, Hashable {

        case doctype(Doctype)

        case start(Tag)

        case end(Tag)

        case comment(String)

        case instruction(Instruction)

        case text(String)
    }
}
