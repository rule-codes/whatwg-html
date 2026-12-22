extension WHATWG.HTML.Autocomplete.Attribute.Token {
    // UNFROZEN: a list of keywords; the standard adds keywords
    public enum Other: String {

        case newPassword = "new-password"

        case currentPassword = "current-password"

        case oneTimeCode = "one-time-code"

        case language

        case bday

        case bdayDay = "bday-day"

        case bdayMonth = "bday-month"

        case bdayYear = "bday-year"

        case sex

        case url

        case photo
    }
}

extension WHATWG.HTML.Autocomplete.Attribute.Token.Other: Swift.Sendable {}
