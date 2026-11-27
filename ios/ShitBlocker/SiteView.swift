import SwiftUI
import WebKit

struct SiteView: UIViewRepresentable {
    let site: Site

    func makeCoordinator() -> Coordinator { Coordinator(site: site) }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.websiteDataStore = .default() // mantém o login

        let blocked = site.blockedPaths.map { "'\($0)'" }.joined(separator: ",")
        let css = site.css.replacingOccurrences(of: "`", with: "")
        let js = """
        (function() {
          var style = document.createElement('style');
          style.textContent = `\(css)`;
          (document.head || document.documentElement).appendChild(style);
          var blocked = [\(blocked)];
          function check() {
            var p = location.pathname;
            if (blocked.some(function(b) { return p.indexOf(b) === 0; })) {
              history.length > 1 ? history.back() : location.replace('/');
            }
          }
          // SPAs trocam de página sem recarregar: verifica sempre que a URL muda
          var push = history.pushState, rep = history.replaceState;
          history.pushState = function() { push.apply(this, arguments); check(); };
          history.replaceState = function() { rep.apply(this, arguments); check(); };
          window.addEventListener('popstate', check);
          setInterval(check, 500);
          check();
        })();
        """
        config.userContentController.addUserScript(
            WKUserScript(source: js, injectionTime: .atDocumentStart, forMainFrameOnly: true))

        let web = WKWebView(frame: .zero, configuration: config)
        web.navigationDelegate = context.coordinator
        web.allowsBackForwardNavigationGestures = true
        web.customUserAgent = "Mozilla/5.0 (iPhone; CPU iPhone OS 17_0 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/17.0 Mobile/15E148 Safari/604.1"
        web.load(URLRequest(url: site.home))
        return web
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKNavigationDelegate {
        let site: Site
        init(site: Site) { self.site = site }

        // Bloqueia também carregamentos completos de página para Reels/Shorts
        func webView(_ webView: WKWebView, decidePolicyFor action: WKNavigationAction,
                     decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            let path = action.request.url?.path ?? ""
            if action.targetFrame?.isMainFrame != false,
               site.blockedPaths.contains(where: { path.hasPrefix($0) }) {
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }
    }
}
