import 'package:get/get.dart';
import 'package:research_app/components/PDF_Viewer/pdf_viewer_controller.dart';

class PdfViewerBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => PdfViewerController());
  }
}
