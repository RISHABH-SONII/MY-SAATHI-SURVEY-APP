import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/material.dart';

class WebController extends GetxController {
  WebViewController webController = WebViewController();
  final RxBool isLoading = true.obs; // Loading state

  void initializeWebView(String url) {
    webController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0xFFFFFFFF))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            debugPrint("WebView is loading: $progress%");
          },
          onPageStarted: (String url) {
            isLoading.value = true; // Show loader when page starts loading
            debugPrint("Page started loading: $url");
          },
          onPageFinished: (String url) {
            isLoading.value = false; // Hide loader when page finishes loading
            debugPrint("Page finished loading: $url");
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint("WebView Error: ${error.description}");
          },
        ),
      )
      ..loadRequest(Uri.parse(url)); // Load the provided URL
  }
}
