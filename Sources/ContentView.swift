import SwiftUI
import WebKit

struct QuizWebView: UIViewRepresentable {
    let fileURL: URL

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.isOpaque = false
        webView.backgroundColor = UIColor(red: 0.933, green: 0.945, blue: 0.965, alpha: 1.0)
        webView.scrollView.bounces = false
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.loadFileURL(fileURL, allowingReadAccessTo: fileURL.deletingLastPathComponent())
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) { }
}

struct ContentView: View {
    var body: some View {
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            QuizWebView(fileURL: url)
        } else {
            Text("index.html 未打包进 App")
        }
    }
}
