import Testing
import WHATWG_HTML

private typealias ButtonTypeAttribute = WHATWG.HTML.Button.`Type`.Attribute

enum `ButtonType Tests` {}

extension `ButtonType Tests` {
    @Suite struct `ButtonType Test` {
        @Test(.tags(.`section the-button-element`)) func `ButtonType attribute should be type`() {
            #expect(ButtonTypeAttribute.attribute == "type")
        }

        @Test(.tags(.`section the-button-element`)) func `ButtonType convenience properties`() {
            #expect(ButtonTypeAttribute.submit.rawValue == "submit")
            #expect(ButtonTypeAttribute.reset.rawValue == "reset")
            #expect(ButtonTypeAttribute.button.rawValue == "button")
        }
    }
}
