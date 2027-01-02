import Testing
import WHATWG_HTML

enum `PopoverTargetAction Tests` {}

extension `PopoverTargetAction Tests` {
    @Suite struct `PopoverTargetAction Test` {
        @Test(.tags(.`section the-popover-target-attributes`)) func `PopoverTargetAction attribute should be popovertargetaction`() {
            #expect(WHATWG.HTML.PopoverTargetAction.Attribute.attribute == "popovertargetaction")
        }

        @Test(.tags(.`section the-popover-target-attributes`)) func `PopoverTargetAction should have predefined values`() {
            #expect(WHATWG.HTML.PopoverTargetAction.Attribute.show.rawValue == "show")
            #expect(WHATWG.HTML.PopoverTargetAction.Attribute.hide.rawValue == "hide")
            #expect(WHATWG.HTML.PopoverTargetAction.Attribute.toggle.rawValue == "toggle")
        }
    }
}
