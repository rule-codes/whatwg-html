#if Render
    import WHATWG_HTML
    import WHATWG_HTML_Render
    import Testing

    @Suite struct `Element Attribute Tests` {
        @Test func `Anchor writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Anchor.Element(attributionsrc: "s", download: "d", href: "/a", hreflang: "en", ping: "/p", referrerpolicy: .noReferrer, rel: .help, target: .blank) { "c" }
            #expect(try String(html) == #"<a target="_blank" rel="help" referrerpolicy="no-referrer" ping="/p" hreflang="en" href="/a" download="d" attributionsrc="s">c</a>"#)
        }

        @Test func `Area writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Area.Element(shape: nil, alt: "A", href: "/a", download: "d", ping: "/p", referrerpolicy: .noReferrer, rel: .help, target: .blank)
            #expect(try String(html) == #"<area target="_blank" rel="help" referrerpolicy="no-referrer" ping="/p" download="d" href="/a" alt="A">"#)
        }

        @Test func `Area circle writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Area.Element.circle(x: 1, y: 2, radius: 3, href: "/a", alt: "A")
            #expect(try String(html) == #"<area href="/a" alt="A" shape="circle" coords="1,2,3">"#)
        }

        @Test func `Area default writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Area.Element.defaultArea(href: "/a", alt: "A")
            #expect(try String(html) == #"<area href="/a" alt="A" shape="default">"#)
        }

        @Test func `Area polygon writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Area.Element.polygon(points: [(1, 2), (3, 4)], href: "/a", alt: "A")
            #expect(try String(html) == #"<area href="/a" alt="A" shape="poly" coords="1,2,3,4">"#)
        }

        @Test func `Area rectangle writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Area.Element.rectangle(x1: 1, y1: 2, x2: 3, y2: 4, href: "/a", alt: "A")
            #expect(try String(html) == #"<area href="/a" alt="A" shape="rect" coords="1,2,3,4">"#)
        }

        @Test func `Audio writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Audio.Element(
                src: "a.mp3",
                controls: .init(),
                autoplay: .init(),
                loop: .init(),
                muted: .init(),
                preload: .auto,
                crossorigin: .anonymous,
                controlslist: .nodownload,
                disableremoteplayback: .init()
            ) { "c" }
            #expect(try String(html) == #"<audio disableremoteplayback controlslist="nodownload" preload="auto" crossorigin="anonymous" muted loop autoplay controls src="a.mp3">c</audio>"#)
        }

        @Test func `Base both writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Base.Element(href: "/a", target: .blank) { "c" }
            #expect(try String(html) == #"<base target="_blank" href="/a">"#)
        }

        @Test func `Base href writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Base.Element(href: "/a") { "c" }
            #expect(try String(html) == #"<base href="/a">"#)
        }

        @Test func `Base target writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Base.Element(target: .blank) { "c" }
            #expect(try String(html) == #"<base target="_blank">"#)
        }

        @Test func `BidirectionalTextOverride writes the attributes it holds`() throws {
            let html = WHATWG.HTML.BidirectionalTextOverride.Element(dir: .rtl) { "c" }
            #expect(try String(html) == #"<bdo dir="rtl">c</bdo>"#)
        }

        @Test func `BlockQuote writes the attributes it holds`() throws {
            let html = WHATWG.HTML.BlockQuote.Element(cite: "/c") { "c" }
            #expect(try String(html) == #"<blockquote cite="/c">c</blockquote>"#)
        }

        @Test func `Body writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Body.Element { "c" }
            #expect(try String(html) == "<body>c</body>")
        }

        @Test func `Button writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Button.Element(
                type: .submit,
                disabled: .init(),
                form: "f",
                name: "n",
                value: "v",
                autofocus: .init(),
                formaction: "/a",
                formenctype: "text/plain",
                formmethod: .post,
                formnovalidate: .init(),
                formtarget: .blank,
                popovertarget: "p",
                popovertargetaction: .show
            ) { "c" }
            #expect(
                try String(html)
                    == #"<button popovertargetaction="show" popovertarget="p" formtarget="_blank" formnovalidate formmethod="post" formenctype="text/plain" formaction="/a" autofocus value="v" name="n" form="f" disabled type="submit">c</button>"#
            )
        }

        @Test func `Canvas writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Canvas.Element(width: 3, height: 2) { "c" }
            #expect(try String(html) == #"<canvas height="2" width="3">c</canvas>"#)
        }

        @Test func `ContentTemplate writes the attributes it holds`() throws {
            let html = WHATWG.HTML.ContentTemplate.Element(shadowrootmode: .open, shadowrootclonable: .init(), shadowrootdelegatesfocus: .init()) { "c" }
            #expect(try String(html) == #"<template shadowrootdelegatesfocus shadowrootclonable shadowrootmode="open">c</template>"#)
        }

        @Test func `Data writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Data.Element(value: "v") { "c" }
            #expect(try String(html) == #"<data value="v">c</data>"#)
        }

        @Test func `Definition writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Definition.Element(title: "t") { "c" }
            #expect(try String(html) == #"<dfn title="t">c</dfn>"#)
        }

        @Test func `Del writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Del.Element(cite: "/c", datetime: "2026-12-22") { "c" }
            #expect(try String(html) == #"<del datetime="2026-12-22" cite="/c">c</del>"#)
        }

        @Test func `Details writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Details.Element(open: .init(), name: "n") { "c" }
            #expect(try String(html) == #"<details name="n" open>c</details>"#)
        }

        @Test func `Dialog writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Dialog.Element(open: .init()) { "c" }
            #expect(try String(html) == "<dialog open>c</dialog>")
        }

        @available(*, deprecated)
        @Test func `Directory writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Directory.Element(compact: .init()) { "c" }
            #expect(try String(html) == "<dir compact>c</dir>")
        }

        @Test func `Embed writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Embed.Element(src: "a", type: "text/plain", width: 3, height: 2) { "c" }
            #expect(try String(html) == #"<embed width="3" height="2" type="text/plain" src="a">"#)
        }

        @Test func `ExternalObject writes the attributes it holds`() throws {
            let html = WHATWG.HTML.ExternalObject.Element(data: "a", type: "text/plain", form: "f", name: "n", height: 2, width: 3, usemap: "#m") { "c" }
            #expect(try String(html) == ##"<object usemap="#m" width="3" height="2" name="n" form="f" type="text/plain" data="a">c</object>"##)
        }

        @Test func `FencedFrame writes the attributes it holds`() throws {
            let html = WHATWG.HTML.FencedFrame.Element(allow: "a", height: 2, width: 3) { "c" }
            #expect(try String(html) == #"<fencedframe width="3" height="2" allow="a">c</fencedframe>"#)
        }

        @Test func `FieldSet writes the attributes it holds`() throws {
            let html = WHATWG.HTML.FieldSet.Element(disabled: .init(), form: "f", name: "n") { "c" }
            #expect(try String(html) == #"<fieldset name="n" form="f" disabled>c</fieldset>"#)
        }

        @available(*, deprecated)
        @Test func `Font writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Font.Element(color: "red", face: "serif", size: 3) { "c" }
            #expect(try String(html) == #"<font size="3" face="serif" color="red">c</font>"#)
        }

        @Test func `Form writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Form.Element(
                autocapitalize: .sentences,
                autocomplete: .off,
                name: "n",
                rel: .help,
                action: "/a",
                enctype: "text/plain",
                method: .init(value: "post"),
                novalidate: .init(),
                target: .blank
            ) { "c" }
            #expect(try String(html) == #"<form target="_blank" novalidate method="post" enctype="text/plain" action="/a" rel="help" name="n" autocomplete="off" autocapitalize="sentences">c</form>"#)
        }

        @available(*, deprecated)
        @Test func `Frame writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Frame.Element(src: "a", name: "n", noresize: .init(), scrolling: .no, marginheight: 2, marginwidth: 3, frameborder: 1) { "c" }
            #expect(try String(html) == #"<frame frameborder="1" marginwidth="3" marginheight="2" scrolling="no" noresize name="n" src="a">"#)
        }

        @available(*, deprecated)
        @Test func `Frameset writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Frameset.Element(cols: 3, rows: 2) { "c" }
            #expect(try String(html) == #"<frameset rows="2" cols="3">c</frameset>"#)
        }

        @Test func `HtmlRoot writes the attributes it holds`() throws {
            let html = WHATWG.HTML.HtmlRoot.Element(xmlns: .html) { "c" }
            #expect(try String(html) == #"<html xmlns="http://www.w3.org/1999/xhtml">c</html>"#)
        }

        @Test func `InlineFrame writes the attributes it holds`() throws {
            let html = WHATWG.HTML.InlineFrame.Element(
                src: "a",
                srcdoc: "d",
                name: "n",
                sandbox: "s",
                allowfullscreen: .init(),
                allow: "a",
                width: 3,
                height: 2,
                loading: .lazy,
                referrerpolicy: .noReferrer
            ) { "c" }
            #expect(try String(html) == #"<iframe referrerpolicy="no-referrer" loading="lazy" height="2" width="3" allow="a" allowfullscreen name="n" sandbox="s" src="a" srcdoc="d">c</iframe>"#)
        }

        @Test func `InlineQuotation writes the attributes it holds`() throws {
            let html = WHATWG.HTML.InlineQuotation.Element(cite: "/c") { "c" }
            #expect(try String(html) == #"<q cite="/c">c</q>"#)
        }

        @Test func `Input button writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .button(.init(value: "v")))
            #expect(try String(html) == #"<input value="v" type="button">"#)
        }

        @Test func `Input checkbox writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .checkbox(.init(value: "v", checked: .init(), required: .init())))
            #expect(try String(html) == #"<input required checked value="v" type="checkbox">"#)
        }

        @Test func `Input color writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .color(.init(value: "#000000")))
            #expect(try String(html) == ##"<input value="#000000" type="color">"##)
        }

        @Test func `Input date writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .date(.init(value: "v", minimum: 1, maximum: 9, step: 2, required: .init())))
            #expect(try String(html) == #"<input required step="2.0" max="9" min="1" value="v" type="date">"#)
        }

        @Test func `Input datetime-local writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .datetimeLocal(.init(value: "v", minimum: 1, maximum: 9, step: 2, required: .init())))
            #expect(try String(html) == #"<input required step="2.0" max="9" min="1" value="v" type="datetime-local">"#)
        }

        @Test func `Input email writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .email(.init(value: "v", maxlength: 9, minlength: 1, required: .init(), multiple: .init(), pattern: "p", placeholder: "h", readonly: .init(), size: 3))
            )
            #expect(try String(html) == #"<input size="3" readonly placeholder="h" pattern="p" required multiple minlength="1" maxlength="9" value="v" type="email">"#)
        }

        @Test func `Input file writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .file(.init(accept: "image/png", capture: "user", multiple: .init(), required: .init())))
            #expect(try String(html) == #"<input required multiple capture="user" accept="image/png" type="file">"#)
        }

        @Test func `Input hidden writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(name: "n", disabled: .init(), form: "f", type: .hidden(.init(value: "v")))
            #expect(try String(html) == #"<input value="v" form="f" type="hidden" disabled name="n">"#)
        }

        @Test func `Input image writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .image(.init(src: "a.png", alt: "A", height: 2, width: 3, form: .init(action: "/a", enctype: "text/plain", method: .post, novalidate: .init(), target: .blank)))
            )
            #expect(try String(html) == #"<input formtarget="_blank" formnovalidate formmethod="post" formenctype="text/plain" formaction="/a" src="a.png" width="3" height="2" alt="A" type="image">"#)
        }

        @Test func `Input month writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .month(.init(value: "v", list: "l", minimum: 1, maximum: 9, readonly: .init(), step: 2, required: .init())))
            #expect(try String(html) == #"<input required step="2.0" readonly max="9" min="1" list="l" value="v" type="month">"#)
        }

        @Test func `Input number writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .number(.init(value: "v", minimum: 1, maximum: 9, placeholder: "h", readonly: .init(), required: .init(), step: 2)))
            #expect(try String(html) == #"<input required step="2.0" readonly placeholder="h" max="9" min="1" value="v" type="number">"#)
        }

        @Test func `Input password writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .password(.init(value: "v", maxlength: 9, minlength: 1, pattern: "p", placeholder: "h", readonly: .init(), size: 3, autocomplete: .off, required: .init()))
            )
            #expect(try String(html) == #"<input required autocomplete="off" size="3" readonly placeholder="h" pattern="p" minlength="1" maxlength="9" value="v" type="password">"#)
        }

        @Test func `Input radio writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .radio(.init(value: "v", checked: .init(), required: .init())))
            #expect(try String(html) == #"<input required checked value="v" type="radio">"#)
        }

        @Test func `Input range writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .range(.init(value: "v", minimum: 1, maximum: 9, step: 2, list: "l")))
            #expect(try String(html) == #"<input list="l" step="2.0" max="9" min="1" value="v" type="range">"#)
        }

        @Test func `Input reset writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .reset(.init(value: "v")))
            #expect(try String(html) == #"<input value="v" type="reset">"#)
        }

        @Test func `Input search writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .search(.init(value: "v", list: "l", maxlength: 9, minlength: 1, pattern: "p", placeholder: "h", readonly: .init(), size: 3, spellcheck: .init(), required: .init()))
            )
            #expect(try String(html) == #"<input required spellcheck="true" size="3" readonly placeholder="h" pattern="p" minlength="1" maxlength="9" list="l" value="v" type="search">"#)
        }

        @Test func `Input submit writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .submit(.init(value: "v", formaction: "/a", formenctype: "text/plain", formmethod: .post, formnovalidate: .init(), formtarget: .blank)))
            #expect(try String(html) == #"<input value="v" formtarget="_blank" formnovalidate formmethod="post" formenctype="text/plain" formaction="/a" type="submit">"#)
        }

        @Test func `Input tel writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .tel(.init(value: "v", list: "l", maxlength: 9, minlength: 1, pattern: "p", placeholder: "h", readonly: .init(), size: 3, required: .init())))
            #expect(try String(html) == #"<input required size="3" readonly placeholder="h" pattern="p" minlength="1" maxlength="9" list="l" value="v" type="tel">"#)
        }

        @Test func `Input text writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .text(.init(value: "v", list: "l", maxlength: 9, minlength: 1, pattern: "p", placeholder: "h", readonly: .init(), size: 3, spellcheck: .init(), required: .init()))
            )
            #expect(try String(html) == #"<input required spellcheck="true" size="3" readonly placeholder="h" pattern="p" minlength="1" maxlength="9" list="l" value="v" type="text">"#)
        }

        @Test func `Input time writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .time(.init(value: "v", list: "l", minimum: 1, maximum: 9, readonly: .init(), step: 2, required: .init())))
            #expect(try String(html) == #"<input required step="2.0" readonly max="9" min="1" list="l" value="v" type="time">"#)
        }

        @Test func `Input url writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(
                type: .url(.init(value: "v", list: "l", maxlength: 9, minlength: 1, pattern: "p", placeholder: "h", readonly: .init(), size: 3, spellcheck: .init(), required: .init()))
            )
            #expect(try String(html) == #"<input required spellcheck="true" size="3" readonly placeholder="h" pattern="p" minlength="1" maxlength="9" list="l" value="v" type="url">"#)
        }

        @Test func `Input week writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Input.Element(type: .week(.init(value: "v", list: "l", minimum: 1, maximum: 9, readonly: .init(), step: 2, required: .init())))
            #expect(try String(html) == #"<input required step="2.0" readonly max="9" min="1" list="l" value="v" type="week">"#)
        }

        @Test func `InsertedText writes the attributes it holds`() throws {
            let html = WHATWG.HTML.InsertedText.Element(cite: "/c", datetime: "2026-12-22") { "c" }
            #expect(try String(html) == #"<ins datetime="2026-12-22" cite="/c">c</ins>"#)
        }

        @Test func `Label writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Label.Element(for: "f") { "c" }
            #expect(try String(html) == #"<label for="f">c</label>"#)
        }

        @Test func `Link writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Link.Element(
                as: .document,
                blocking: .render,
                crossorigin: .anonymous,
                disabled: .init(),
                fetchpriority: .high,
                href: "/a",
                hreflang: "en",
                imagesizes: "1px",
                imagesrcset: "a 1x",
                integrity: "i",
                media: "print",
                referrerpolicy: .noReferrer,
                rel: .help,
                sizes: "any",
                title: "t",
                type: "text/css"
            )
            #expect(
                try String(html)
                    == #"<link type="text/css" title="t" sizes="any" rel="help" referrerpolicy="no-referrer" media="print" integrity="i" imagesrcset="a 1x" imagesizes="1px" hreflang="en" href="/a" fetchpriority="high" disabled crossorigin="anonymous" blocking="render" as="document">"#
            )
        }

        @Test func `ListItem writes the attributes it holds`() throws {
            let html = WHATWG.HTML.ListItem.Element(value: 3) { "c" }
            #expect(try String(html) == #"<li value="3">c</li>"#)
        }

        @Test func `Map writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Map.Element(name: "n") { "c" }
            #expect(try String(html) == #"<map name="n">c</map>"#)
        }

        @available(*, deprecated)
        @Test func `Marquee writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Marquee.Element(
                behavior: "slide",
                bgcolor: "red",
                direction: .left,
                height: 2,
                hspace: "1",
                loop: .init(),
                scrollamount: "4",
                scrolldelay: "5",
                truespeed: .init(),
                vspace: "6",
                width: 3
            ) { "c" }
            #expect(
                try String(html) == #"<marquee width="3" truespeed vspace="6" loop scrollamount="4" scrolldelay="5" height="2" hspace="1" direction="left" behavior="slide" bgcolor="red">c</marquee>"#
            )
        }

        @Test func `Meta all writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Meta.Element(charset: .utf8, content: "c", httpEquiv: .contentType, media: "print", name: .author, property: "og:title")
            #expect(try String(html) == #"<meta property="og:title" name="author" media="print" http-equiv="content-type" content="c" charset="utf-8">"#)
        }

        @Test func `Meter writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Meter.Element(value: 0.5, minimum: 0, maximum: 1, low: 0.25, high: 0.75, optimum: 0.5, form: "f") { "c" }
            #expect(try String(html) == #"<meter form="f" optimum="0.5" high="0.75" low="0.25" max="1" min="0" value="0.5">c</meter>"#)
        }

        @Test func `Option writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Option.Element(disabled: .init(), label: "l", selected: .init(), value: "v") { "c" }
            #expect(try String(html) == #"<option value="v" selected label="l" disabled>c</option>"#)
        }

        @Test func `OptionGroup writes the attributes it holds`() throws {
            let html = WHATWG.HTML.OptionGroup.Element(disabled: .init(), label: "l") { "c" }
            #expect(try String(html) == #"<optgroup label="l" disabled>c</optgroup>"#)
        }

        @Test func `OrderedList writes the attributes it holds`() throws {
            let html = WHATWG.HTML.OrderedList.Element(reversed: .init(), start: 3, type: "a") { "c" }
            #expect(try String(html) == #"<ol type="a" start="3" reversed>c</ol>"#)
        }

        @Test func `Output writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Output.Element(for: "a", form: "f", name: "n") { "c" }
            #expect(try String(html) == #"<output name="n" form="f" for="a">c</output>"#)
        }

        @Test func `ProgressIndicator writes the attributes it holds`() throws {
            let html = WHATWG.HTML.ProgressIndicator.Element(maximum: 9, value: 3) { "c" }
            #expect(try String(html) == #"<progress value="3.0" max="9">c</progress>"#)
        }

        @Test func `Script writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Script.Element(
                src: "a.js",
                async: .init(),
                defer: .init(),
                type: "module",
                integrity: "i",
                referrerpolicy: .noReferrer,
                nomodule: .init(),
                fetchpriority: .high,
                blocking: .render,
                crossorigin: .anonymous,
                nonce: "n",
                attributionsrc: "s"
            )
            #expect(
                try String(html)
                    == #"<script attributionsrc="s" nonce="n" crossorigin="anonymous" blocking="render" fetchpriority="high" nomodule referrerpolicy="no-referrer" integrity="i" type="module" defer async src="a.js"></script>"#
            )
        }

        @Test func `Select writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Select.Element(multiple: .init(), name: "n", required: .init(), size: 3, disabled: .init(), form: "f", autofocus: .init()) { "c" }
            #expect(try String(html) == #"<select autofocus form="f" disabled size="3" required name="n" multiple>c</select>"#)
        }

        @Test func `Source writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Source.Element(type: "video/mp4", src: "a", srcset: "a 1x", sizes: "1px", media: "print", height: 2, width: 3)
            #expect(try String(html) == #"<source width="3" height="2" media="print" sizes="1px" srcset="a 1x" src="a" type="video/mp4">"#)
        }

        @Test func `Style writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Style.Element(media: "print", blocking: .render, nonce: "n", title: "t") { "c" }
            #expect(try String(html) == #"<style title="t" nonce="n" blocking="render" media="print">c</style>"#)
        }

        @Test func `TableColumn writes the attributes it holds`() throws {
            let html = WHATWG.HTML.TableColumn.Element(span: 2, width: 3) { "c" }
            #expect(try String(html) == #"<col width="3" span="2">"#)
        }

        @Test func `TableColumnGroup writes the attributes it holds`() throws {
            let html = WHATWG.HTML.TableColumnGroup.Element(span: 2) { "c" }
            #expect(try String(html) == #"<colgroup span="2">c</colgroup>"#)
        }

        @Test func `TableDataCell writes the attributes it holds`() throws {
            let html = WHATWG.HTML.TableDataCell.Element(colspan: 2, headers: "h", rowspan: 3) { "c" }
            #expect(try String(html) == #"<td rowspan="3" headers="h" colspan="2">c</td>"#)
        }

        @Test func `TableHeader writes the attributes it holds`() throws {
            let html = WHATWG.HTML.TableHeader.Element(abbr: "a", colspan: 2, headers: "h", rowspan: 3, scope: .row) { "c" }
            #expect(try String(html) == #"<th scope="row" rowspan="3" headers="h" colspan="2" abbr="a">c</th>"#)
        }

        @Test func `Textarea writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Textarea.Element(
                autocapitalize: .sentences,
                autocomplete: .off,
                autocorrect: .on,
                autofocus: .init(),
                cols: 3,
                dirname: "d",
                disabled: .init(),
                form: "f",
                maxlength: 9,
                minlength: 1,
                name: "n",
                placeholder: "h",
                readonly: .init(),
                required: .init(),
                rows: 2,
                spellcheck: .init(),
                wrap: "soft"
            ) { "c" }
            #expect(
                try String(html)
                    == #"<textarea wrap="soft" spellcheck="true" rows="2" required readonly placeholder="h" name="n" minlength="1" maxlength="9" form="f" disabled dirname="d" cols="3" autofocus autocorrect="on" autocomplete="off" autocapitalize="sentences">c</textarea>"#
            )
        }

        @Test func `Time writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Time.Element(datetime: "2026-12-22") { "c" }
            #expect(try String(html) == #"<time datetime="2026-12-22">c</time>"#)
        }

        @Test func `Track writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Track.Element(default: .init(), kind: .captions, src: "a.vtt", srclang: "en", label: "l")
            #expect(try String(html) == #"<track srclang="en" src="a.vtt" label="l" kind="captions" default>"#)
        }

        @Test func `Video writes the attributes it holds`() throws {
            let html = WHATWG.HTML.Video.Element(
                src: "a.mp4",
                controls: .init(),
                autoplay: .init(),
                poster: "p",
                loop: .init(),
                muted: .init(),
                width: 3,
                height: 2,
                preload: .auto,
                playsinline: .init(),
                crossorigin: .anonymous,
                controlslist: .nodownload,
                disablepictureinpicture: .init(),
                disableremoteplayback: .init()
            ) { "c" }
            #expect(
                try String(html)
                    == #"<video disableremoteplayback disablepictureinpicture controlslist="nodownload" crossorigin="anonymous" playsinline preload="auto" height="2" width="3" muted loop poster="p" autoplay controls src="a.mp4">c</video>"#
            )
        }

        @Test func `WebComponentSlot writes the attributes it holds`() throws {
            let html = WHATWG.HTML.WebComponentSlot.Element(name: "n") { "c" }
            #expect(try String(html) == #"<slot name="n">c</slot>"#)
        }
    }
#endif
