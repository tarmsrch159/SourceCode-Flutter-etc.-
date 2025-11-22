import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:http/http.dart' as http;

class WebViewJS extends StatefulWidget {
  const WebViewJS({super.key});

  @override
  State<WebViewJS> createState() => _WebViewJSState();
}

class _WebViewJSState extends State<WebViewJS> {
  late WebViewController webViewController;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Second Route'),
      ),
      body: SizedBox(
        height: 300,
        child: WebView(
          initialUrl: "",
          javascriptMode: JavascriptMode.unrestricted,
          onWebViewCreated: (WebViewController web) {
            print("------created------");
            webViewController = web;
            _loadUrlWithJavaScript();
            print("------done------");
          },
        ),
      ),
    );
  }

  void _loadUrlWithJavaScript() async {
    final String url =
        'https://s3.tradingview.com/external-embedding/embed-widget-timeline.js';

    // Fetch the JavaScript content from the URL
    final String jsContent = await fetchJavaScriptContent(url);

    // Create an HTML template with the fetched JavaScript
    final String htmlContent = '''
      <!DOCTYPE html>
      <html lang="en">
      <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>WebView with JavaScript</title>
      </head>
      <body>
        <div id="widget-container"></div>
        <script>
          $jsContent
        </script>
      </body>
      </html>
    ''';

    // Load the HTML content into the WebView
    webViewController.loadUrl(Uri.dataFromString(htmlContent,
            mimeType: 'text/html', encoding: Encoding.getByName('utf-8'))
        .toString());
  }

  Future<String> fetchJavaScriptContent(String url) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // Check if the content type is JSON
      if (response.headers['content-type']?.contains('application/json') ??
          false) {
        try {
          final jsonResponse = jsonDecode(response.body);
          // Do something with the JSON response
          print('JSON Response: $jsonResponse');
        } catch (e) {
          print('Error decoding JSON: $e');
        }
      } else {
        // Handle non-JSON response
        print('Response is not JSON. Content: ${response.body}');
      }
      return response.body;
    } else {
      throw Exception('Failed to load JavaScript content');
    }
  }
}
