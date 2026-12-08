//
//  YouTubePlayer.swift
//  DSMovie
//
//  Created by Dilshod Sobirov on 02/06/2026.
//

import SwiftUI
import WebKit
 
struct YoutubePlayer: UIViewRepresentable {
    let videoId: String
 
    func makeCoordinator() -> Coordinator {
        Coordinator()
    }
 
    func makeUIView(context: Context) -> WKWebView {
        let contentController = WKUserContentController()
        contentController.add(context.coordinator, name: "ytHandler")
 
        let config = WKWebViewConfiguration()
        config.userContentController = contentController
        config.allowsInlineMediaPlayback = true
 
        let webView = WKWebView(frame: .zero, configuration: config)
        webView.scrollView.isScrollEnabled = false
        webView.navigationDelegate = context.coordinator
        return webView
    }
 
    func updateUIView(_ webView: WKWebView, context: Context) {
        guard !videoId.isEmpty else {
            print(" videoId is empty, nothing to load")
            return
        }
 
        // Real origin string. Doesn't need to resolve to anything —
        // it just has to be a plausible https:// domain that stays
        // CONSISTENT, and must NOT be youtube.com itself.
        let originString = "https://dsmovieapp.local"
 
        let html = """
        <!DOCTYPE html>
        <html>
        <head>
          <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
          <style>
            html, body { margin:0; padding:0; background:#000; height:100%; }
            #player { width:100%; height:100%; }
          </style>
        </head>
        <body>
          <div id="player"></div>
          <script src="https://www.youtube.com/iframe_api"></script>
          <script>
            var player;
            function onYouTubeIframeAPIReady() {
              player = new YT.Player('player', {
                videoId: '\(videoId)',
                playerVars: {
                  playsinline: 1,
                  origin: '\(originString)'
                },
                events: {
                  'onReady': function(e) {
                    window.webkit.messageHandlers.ytHandler.postMessage('READY');
                  },
                  'onError': function(e) {
                    window.webkit.messageHandlers.ytHandler.postMessage('ERROR:' + e.data);
                  }
                }
              });
            }
          </script>
        </body>
        </html>
        """
 
        webView.loadHTMLString(html, baseURL: URL(string: originString))
    }
 
    class Coordinator: NSObject, WKScriptMessageHandler, WKNavigationDelegate {
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard let body = message.body as? String else { return }
            if body.hasPrefix("ERROR:") {
                let code = body.replacingOccurrences(of: "ERROR:", with: "")
                print(" YouTube player onError code: \(code)")
                // 2  = invalid videoId parameter
                // 5  = HTML5 player error
                // 100 = video not found / removed / private
                // 101 / 150 = embedding disabled by video owner
            } else {
                print(" YouTube player event: \(body)")
            }
        }
 
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            print(" WKWebView navigation failed: \(error.localizedDescription)")
        }
 
        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            print(" WKWebView provisional navigation failed: \(error.localizedDescription)")
        }
    }
}
