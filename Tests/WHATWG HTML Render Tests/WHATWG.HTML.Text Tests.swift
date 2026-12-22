#if Render
    import WHATWG_HTML_Render
    import WHATWG_HTML_Render_Test_Support
    import Testing
    import WHATWG_HTML

    @Suite struct `WHATWG.HTML.Text Tests` {
        @Test(arguments: [
            "Hello, World!", "Héllo, Wörld! Señor, naïve, café", "Größe, Äpfel, Übung", "français, élève, où, ça",
            "こんにちは コンニチハ 日本語", "你好世界，繁體中文，臺灣", "안녕하세요, 한국어", "مرحبا بالعالم", "שלום עולם", "สวัสดีครับ",
            "नमस्ते दुनिया", "Привет мир", "Γειά σου Κόσμε", "Hello 👋 World 🌍 👋🏽 👨‍👩‍👧‍👦 🏳️‍🌈 🇺🇸",
            "∑ ∏ ∫ √ ∞ ≠ ≤ $ € £ ¥ ₹ ₿ ← → ⇒ • ° © ® ™", "cafe\u{0301}", "zero\u{200B}width", "Hello \u{202E}dlroW",
            "\u{FEFF}Content with a byte order mark", "\\u003cscript\\u003e", "Column1\tColumn2", "Line 1\nLine 2\nLine 3", "   ",
        ]) func `text is written byte for byte where nothing needs an entity`(text: String) throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(text) })
            #expect(html == "<p>\(text)</p>")
        }

        @Test func `script tags in text are written as entities`() throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(#"<script>alert('XSS')</script>"#) })
            #expect(html == "<p>&lt;script&gt;alert('XSS')&lt;/script&gt;</p>")
        }

        @Test func `an element written as text stays text`() throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(#"<a href="javascript:alert('XSS')">Click</a><IMG SRC=x onerror="alert(1)">"#) })
            #expect(html == #"<p>&lt;a href="javascript:alert('XSS')"&gt;Click&lt;/a&gt;&lt;IMG SRC=x onerror="alert(1)"&gt;</p>"#)
        }

        @Test func `entities written in text are escaped again`() throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(#"&#60;script&#62; &#x3C;/script&#x3E;"#) })
            #expect(html == "<p>&amp;#60;script&amp;#62; &amp;#x3C;/script&amp;#x3E;</p>")
        }

        @Test func `unbalanced and mixed case tags stay text`() throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(#"<<ScRiPt>script>alert(1)<</script>/script>"#) })
            #expect(html == "<p>&lt;&lt;ScRiPt&gt;script&gt;alert(1)&lt;&lt;/script&gt;/script&gt;</p>")
        }

        @Test func `a tag broken by a zero width space stays text`() throws {
            let html = try String(tag("p") { WHATWG.HTML.Text(#"<scr\#u{200B}ipt>x</scr\#u{200B}ipt>"#) })
            #expect(html == "<p>&lt;scr\u{200B}ipt&gt;x&lt;/scr\u{200B}ipt&gt;</p>")
        }

        @Test func `empty text writes nothing`() throws {
            let html = try String(WHATWG.HTML.Text(""))
            #expect(html.isEmpty)
        }

        @Test func `a string literal makes text`() throws {
            let html = try String(tag("p") { "a & b" as WHATWG.HTML.Text })
            #expect(html == "<p>a &amp; b</p>")
        }

        @Test func `two texts joined render as one run`() throws {
            let html = try String(WHATWG.HTML.Text("a<") + WHATWG.HTML.Text("b"))
            #expect(html == "a&lt;b")
        }

        @Test func `a very long text is written whole`() throws {
            let long = String(repeating: "a", count: 100_000)
            let html = try String(tag("p") { WHATWG.HTML.Text(long) })
            let expected = "<p>" + long + "</p>"
            #expect(html == expected)
        }

        @Test
        func `text escapes ampersand and angle brackets and leaves quotes alone`() throws {
            let html = tag("b") { WHATWG.HTML.Text("a&b<c>d\"e'f") }

            #expect(try String(html) == "<b>a&amp;b&lt;c&gt;d\"e'f</b>")
        }

        @Test
        func `text made only of escaped bytes is written as entities`() throws {
            let html = tag("b") { WHATWG.HTML.Text("<&&>") }

            #expect(try String(html) == "<b>&lt;&amp;&amp;&gt;</b>")
        }

        @Test
        func `text keeps what stands before the first and after the last escaped byte`() throws {
            let html = tag("b") { WHATWG.HTML.Text("a long stretch of plain text < and another long stretch of plain text") }

            #expect(
                try String(html)
                    == "<b>a long stretch of plain text &lt; and another long stretch of plain text</b>"
            )
        }

        @Test
        func `text beyond ASCII is written byte for byte`() throws {
            let html = tag("b") { WHATWG.HTML.Text("café <über> 法律 & 🇳🇱") }

            #expect(try String(html) == "<b>café &lt;über&gt; 法律 &amp; 🇳🇱</b>")
        }
    }
#endif
