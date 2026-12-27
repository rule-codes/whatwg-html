#if Tree
    import WHATWG_HTML

    extension WHATWG.HTML.Parser.Name {

        enum Known: UInt8, CaseIterable {
            case other
            case a
            case address
            case applet
            case area
            case article
            case aside
            case b
            case base
            case basefont
            case bgsound
            case big
            case blockquote
            case body
            case br
            case button
            case caption
            case center
            case code
            case col
            case colgroup
            case dd
            case details
            case dialog
            case dir
            case div
            case dl
            case dt
            case em
            case embed
            case fieldset
            case figcaption
            case figure
            case font
            case footer
            case form
            case frame
            case frameset
            case h1
            case h2
            case h3
            case h4
            case h5
            case h6
            case head
            case header
            case hgroup
            case hr
            case html
            case i
            case iframe
            case image
            case img
            case input
            case keygen
            case li
            case link
            case listing
            case main
            case malignmark
            case marquee
            case math
            case menu
            case meta
            case mglyph
            case nav
            case nobr
            case noembed
            case noframes
            case noscript
            case object
            case ol
            case optgroup
            case option
            case output
            case p
            case param
            case plaintext
            case pre
            case rb
            case rp
            case rt
            case rtc
            case ruby
            case s
            case script
            case search
            case section
            case select
            case small
            case source
            case span
            case strike
            case strong
            case style
            case sub
            case summary
            case sup
            case svg
            case table
            case tbody
            case td
            case template
            case textarea
            case tfoot
            case th
            case thead
            case title
            case tr
            case track
            case tt
            case u
            case ul
            case `var`
            case wbr
            case xmp
        }
    }

    extension WHATWG.HTML.Parser.Name.Known {

        init(_ text: String) {
            self = Self.names[text] ?? .other
        }

        var text: String { Self.texts[Int(rawValue)] }

        private static let texts = allCases.map { "\($0)" }

        private static let names = zip(texts, allCases).dropFirst()
            .reduce(into: [String: Self]()) { names, name in names[name.0] = name.1 }
    }
#endif
