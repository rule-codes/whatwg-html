#if Render
    #if canImport(SwiftUI) && canImport(WebKit)
        public import WHATWG_HTML_Render
        public import SwiftUI
        public import WebKit
        public import WHATWG_HTML

        extension WHATWG.HTML.Document {
            @MainActor
            fileprivate func makeWebView() -> WKWebView {
                let configuration = WKWebViewConfiguration()
                configuration.preferences.setValue(true, forKey: "developerExtrasEnabled")

                let webView = WKWebView(frame: .zero, configuration: configuration)
                loadHTML(into: webView)
                return webView
            }

            @MainActor
            fileprivate func loadHTML(into webView: WKWebView) {
                let html: String
                do throws(WHATWG.HTML.Render.Configuration.Error) {
                    html = try String(self)
                } catch {
                    html = """
                        <!doctype html>
                        <html>
                        <body style="font-family: system-ui; color: #c00; padding: 20px;">
                        <p>Failed to render HTML document</p>
                        </body>
                        </html>
                        """
                }
                webView.loadHTMLString(html, baseURL: nil)
            }
        }

        #if os(macOS)
            extension WHATWG.HTML.Document: SwiftUI.View {
                @_implements(SwiftUI.View,Body)
                public typealias _SwiftUIBody = Never
            }

            extension WHATWG.HTML.Document: SwiftUI.NSViewRepresentable {
                public typealias NSViewType = WKWebView

                public func makeNSView(context: Context) -> WKWebView {
                    makeWebView()
                }

                public func updateNSView(
                    _ webView: WKWebView,
                    context: Context
                ) {
                    loadHTML(into: webView)
                }
            }

        #elseif os(iOS)
            extension WHATWG.HTML.Document: SwiftUI.View {
                @_implements(SwiftUI.View,Body)
                public typealias _SwiftUIBody = Never
            }

            extension WHATWG.HTML.Document: SwiftUI.UIViewRepresentable {
                public typealias UIViewType = WKWebView

                public func makeUIView(context: Context) -> WKWebView {
                    makeWebView()
                }

                public func updateUIView(
                    _ webView: WKWebView,
                    context: Context
                ) {
                    loadHTML(into: webView)
                }
            }
        #endif
    #endif
#endif
