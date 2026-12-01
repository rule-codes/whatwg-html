import Testing
import WHATWG_HTML

enum `Input.DatetimeLocal Tests` {}

extension `Input.DatetimeLocal Tests` {
    @Suite struct `Input.DatetimeLocal Test` {
        @Test func `a datetime-local input can be required`() {
            let input = WHATWG.HTML.Input.Element.datetimeLocal(required: true)
            guard case .datetimeLocal(let local) = input.type else {
                Issue.record("not a datetime-local input")
                return
            }
            #expect(local.required?.rawValue == true)
        }
    }
}
