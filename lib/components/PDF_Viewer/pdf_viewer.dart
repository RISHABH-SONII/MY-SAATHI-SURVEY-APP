import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:get/get.dart';
import 'package:research_app/components/PDF_Viewer/pdf_viewer_controller.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';

class PdfViewerScreen extends StatelessWidget {
  PdfViewerScreen({super.key});
  final PdfViewerController controller = Get.put(PdfViewerController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(titleText: "${controller.appBarTittle.toLowerCase()}.pdf",isArrowBack: true,),
      body: Obx(() => controller.isLoading.value ? const Center(child: CircularProgressIndicator())
          : controller.localPath.value != null
          ? PDFView(
        filePath: controller.localPath.value,
        enableSwipe: true,
        swipeHorizontal: false,
        autoSpacing: true,
        pageFling: true,
      )
          : const Center(child: ContentProvider(content: "Failed to load PDF"))),
    );
  }
}
