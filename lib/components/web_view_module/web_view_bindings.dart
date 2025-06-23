import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => WebViewController());
  }
}