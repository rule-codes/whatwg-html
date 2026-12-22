import Testing
import WHATWG_HTML

private typealias InputTypeAttribute = WHATWG.HTML.Input.`Type`.Attribute

enum `Serialized Tests` {}

extension `Serialized Tests` {
    @Suite struct `Boolean attributes` {

        @Test(
            arguments: [
                WHATWG.HTML.Async.Attribute.self,
                WHATWG.HTML.Autofocus.Attribute.self,
                WHATWG.HTML.Checked.Attribute.self,
                WHATWG.HTML.Disabled.Attribute.self,
                WHATWG.HTML.Open.Attribute.self,
                WHATWG.HTML.Reversed.Attribute.self,
            ] as [any WHATWG.HTML.BooleanAttribute.Type]
        )
        func `a present boolean attribute has the empty string as its value, an absent one none`(
            _ type: any WHATWG.HTML.BooleanAttribute.Type
        ) {
            #expect(type.init(rawValue: true).serialized?.isEmpty == true)
            #expect(type.init(rawValue: false).serialized == nil)
        }

        @Test func `a boolean attribute's value is not its description`() {
            let attribute: WHATWG.HTML.Disabled.Attribute = true
            #expect(attribute.description == "true")
            #expect(attribute.serialized?.isEmpty == true)
        }

        @Test func `spellcheck is enumerated, so false is a keyword and not absence`() {
            let on: WHATWG.HTML.Spellcheck.Attribute = true
            let off: WHATWG.HTML.Spellcheck.Attribute = false
            #expect(on.serialized == "true")
            #expect(off.serialized == "false")
        }
    }

    @Suite struct `String attributes` {

        @Test(arguments: ["", "main", "a \"quoted\" & <tagged> value", "日本"])
        func `a string attribute's value is its text, unescaped`(_ text: String) {
            #expect(WHATWG.HTML.Id.Attribute(value: text).serialized == text)
            #expect(WHATWG.HTML.Title.Attribute(value: text).serialized == text)
            #expect(WHATWG.HTML.Href.Attribute(value: text).serialized == text)
        }

        @Test func `a numeric string attribute's value is its number`() {
            let start: WHATWG.HTML.Start.Attribute = 3
            #expect(start.serialized == "3")
        }
    }

    @Suite struct `Other attributes` {

        @Test func `numbers`() {
            #expect(WHATWG.HTML.Tabindex.Attribute(-1).serialized == "-1")
            #expect(WHATWG.HTML.Maxlength.Attribute(5).serialized == "5")
            #expect(WHATWG.HTML.Minlength.Attribute(2).serialized == "2")
            #expect(WHATWG.HTML.High.Attribute(0.5).serialized == "0.5")
            #expect(WHATWG.HTML.Low.Attribute(0.25).serialized == "0.25")
            #expect(WHATWG.HTML.Optimum.Attribute(0.75).serialized == "0.75")
        }

        @Test func `download and attributionsrc are boolean or carry a value`() {
            #expect(WHATWG.HTML.Download.Attribute().serialized?.isEmpty == true)
            #expect(WHATWG.HTML.Download.Attribute(false).serialized == nil)
            #expect(WHATWG.HTML.Download.Attribute("report.pdf").serialized == "report.pdf")
            #expect(WHATWG.HTML.AttributionSrc.Attribute().serialized?.isEmpty == true)
            #expect(WHATWG.HTML.AttributionSrc.Attribute(false).serialized == nil)
            #expect(WHATWG.HTML.AttributionSrc.Attribute("https://a.example").serialized == "https://a.example")
        }

        @Test func `lists, data, value, charset and input type`() {
            #expect(WHATWG.HTML.Accept.Attribute.images.serialized == "image/*")
            #expect(WHATWG.HTML.Exportparts.Attribute("a", "b").serialized == "a, b")
            #expect(
                WHATWG.HTML.Exportparts.Attribute([.init(originalName: "a", exposedName: "c"), .init(originalName: "b", exposedName: "b")])
                    .serialized == "a:c, b"
            )
            #expect(WHATWG.HTML.Data.Attribute(name: "id", value: "7").serialized == "7")
            #expect(WHATWG.HTML.Value.Attribute<String>("x").serialized == "x")
            #expect(WHATWG.HTML.Value.Attribute<Int>(4).serialized == "4")
            #expect(WHATWG.HTML.Value.Attribute<Double>(0.1).serialized == "0.1")
            #expect(WHATWG.HTML.Value.Attribute<Float>(1e20).serialized == "1e+20")
            #expect(WHATWG.HTML.CharSet.Attribute.utf8.serialized == "utf-8")
            #expect(WHATWG.HTML.CharSet.Attribute.attribute == "charset")
            #expect(InputTypeAttribute.datetimeLocal.serialized == "datetime-local")
            #expect(InputTypeAttribute.attribute == "type")
        }
    }
}
