import ISO_8601

extension WHATWG.HTML.Min.Attribute {
    @frozen public enum DateFormat {

        case fullDate

        case month

        case week

        case time

        case dateTimeLocal
    }
}
