#if Tree
    import Testing
    import WHATWG_Encoding
    import WHATWG_HTML
    import WHATWG_HTML_Tree

    @Suite struct `WHATWG.HTML.Parser.Prescan Tests` {

        func encoding(_ text: String) -> WHATWG.Encoding.Encoding? {
            WHATWG.HTML.Parser().document(Array(text.utf8)).encoding
        }

        func scanned(_ text: String) -> WHATWG.Encoding.Encoding? {
            encoding("<title>" + text)
        }

        @Test(
            .tags(.`section determining-the-character-encoding`),
            arguments: [
                "<a t='>' u='<meta charset=utf-8>'>",
                "</a t='>' u='<meta charset=utf-8>'>",
                "<!-- <meta charset=utf-8> -->",
                "<!-- <meta charset=utf-8>",
                "<!x <meta charset=utf-8>>",
                "</ <meta charset=utf-8>>",
                "<?x <meta charset=utf-8>>",
                "<!x <meta charset=utf-8",
                "<metax charset=utf-8>",
                "<meta charset=utf-8",
                "<meta charset='utf-8>",
                "<meta charset=",
                "</",
                "<meta charset=bogus>",
                "<meta =charset=utf-8>",
            ]
        )
        func `a meta tag is read only as a whole tag of its own`(text: String) {
            #expect(scanned(text) == .windows1252)
        }

        @Test(
            .tags(.`section determining-the-character-encoding`),
            arguments: [
                "<meta charset=utf-8>",
                "<META/CHARSET = \"UTF-8\" >",
                "<meta charset='utf-8'>",
                "<meta a charset=utf-8 charset=koi8-r>",
                "<meta a='b'charset=utf-8>",
                "<!--><meta charset=utf-8>",
                "<!-- - -- > --><meta charset=utf-8>",
                "<a=\"><meta charset=utf-8>\">",
                "</1 t='><meta charset=utf-8>'>",
                "<!x><meta charset=utf-8>",
                "</ ><meta charset=utf-8>",
                "<?x><meta charset=utf-8>",
                "< <1<meta charset=utf-8>",
                "<meta charset=bogus><meta charset=utf-8>",
                "<meta b><meta charset=utf-8>",
            ]
        )
        func `a meta tag names the encoding`(text: String) {
            #expect(scanned(text) == .utf8)
        }

        @Test(
            .tags(.`section determining-the-character-encoding`),
            arguments: [
                ("<meta http-equiv=Content-Type content='text/html; charset=koi8-r'>", WHATWG.Encoding.Encoding.koi8_r),
                ("<meta content='charset=koi8-r' http-equiv=\"content-type\">", .koi8_r),
                ("<meta http-equiv=content-type content='CharSet = \"koi8-r\"'>", .koi8_r),
                ("<meta http-equiv=content-type content=\"charset='koi8-r' x\">", .koi8_r),
                ("<meta http-equiv=content-type content='charset charset=koi8-r;x'>", .koi8_r),
                ("<meta http-equiv=content-type content='charset=koi8-r x'>", .koi8_r),
                ("<meta http-equiv=content-type content='text/html'>", .windows1252),
                ("<meta http-equiv=content-type content='charset='>", .windows1252),
                ("<meta http-equiv=content-type content='charset=\"koi8-r'>", .windows1252),
                ("<meta http-equiv=refresh content='charset=koi8-r'>", .windows1252),
                ("<meta content='charset=koi8-r'>", .windows1252),
                ("<meta charset=utf-8 http-equiv=content-type content='charset=koi8-r'>", .utf8),
                ("<meta http-equiv=content-type content='charset=koi8-r' charset=utf-8>", .utf8),
            ]
        )
        func `a content type names the encoding where no charset does`(text: String, found: WHATWG.Encoding.Encoding) {
            #expect(scanned(text) == found)
        }

        @Test(
            .tags(.`section determining-the-character-encoding`),
            arguments: [
                ("<?xml encoding='koi8-r'?>", WHATWG.Encoding.Encoding.koi8_r),
                ("<?xml version=\"1.0\" encoding = \"koi8-r\"?>", .koi8_r),
                ("<?xml encoding='utf-16le'?>", .utf8),
                ("<?xml encoding='utf-16be'?>", .utf8),
                ("<?xml encoding='koi8-r'", .windows1252),
                ("<?xml ?>encoding='koi8-r'>", .windows1252),
                ("<?xml encoding>='koi8-r'>", .windows1252),
                ("<?xml encoding:'koi8-r'?>", .windows1252),
                ("<?xml encoding=xkoi8-rx?>", .windows1252),
                ("<?xml encoding='koi8-r?>", .windows1252),
                ("<?xml encoding=' koi8-r'?>", .windows1252),
                ("<?xml encoding=", .windows1252),
                ("<?xml encoding=>", .windows1252),
                (" <?xml encoding='koi8-r'?>", .windows1252),
                ("<?xml encoding='koi8-r'?><meta charset=utf-8>", .utf8),
            ]
        )
        func `an XML declaration names the encoding where no meta tag does`(text: String, found: WHATWG.Encoding.Encoding) {
            #expect(encoding(text) == found)
        }

        @Test(.tags(.`section determining-the-character-encoding`)) func `an encoding that a meta tag may not name gives way to the one it stands for`() {
            func encoding(_ label: String) -> WHATWG.Encoding.Encoding? {
                WHATWG.HTML.Parser().document(Array("<meta charset=\(label)>".utf8), fallback: .gbk).encoding
            }
            #expect(encoding("x-user-defined") == .windows1252)
            #expect(encoding("utf-16le") == .utf8)
            #expect(encoding("utf-16be") == .utf8)
        }

        @Test(.tags(.`section determining-the-character-encoding`)) func `UTF-16 without a byte order mark is known by its first tag`() {
            #expect(encoding("<\0?\0x\0") == .utf16le)
            #expect(encoding("\0<\0?\0x") == .utf16be)
            let text: [UInt8] = "<?x?><meta charset=koi8-r>".utf8.flatMap { byte -> [UInt8] in [byte, 0] }
            #expect(WHATWG.HTML.Parser().document(text).encoding == .utf16le)
        }

        @Test(.tags(.`section determining-the-character-encoding`)) func `a byte order mark is stronger than what the caller and the text say`() {
            let parser = WHATWG.HTML.Parser()
            let meta = Array("<meta charset=koi8-r>".utf8)
            #expect(parser.document([0xEF, 0xBB, 0xBF] + meta, encoding: .gbk).encoding == .utf8)
            #expect(parser.document([0xFE, 0xFF] + meta, encoding: .gbk).encoding == .utf16be)
            #expect(parser.document([0xFF, 0xFE] + meta, encoding: .gbk).encoding == .utf16le)
            #expect(parser.document(meta, encoding: .gbk).encoding == .gbk)
        }
    }
#endif
