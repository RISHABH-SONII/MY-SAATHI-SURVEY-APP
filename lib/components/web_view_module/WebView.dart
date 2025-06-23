import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/web_view_module/web_view_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:webview_flutter/webview_flutter.dart';

class WebViewScreen extends StatelessWidget {
  final String url;
  final String titleName;
  final WebController controller = Get.put(WebController());

  WebViewScreen({super.key, required this.url,required this.titleName});

  @override
  Widget build(BuildContext context) {
    controller.initializeWebView(url);

    return Scaffold(
      appBar: CustomAppBar2(
        titleText: titleName,
        isArrowBack: true,
        isMenuIcon: false,
        onTap: () {
          Get.offNamed(Routes.dashBoardScreen, arguments: "");
        },
      ),
      body: WebViewWidget(controller: controller.webController),
    );
  }
}
