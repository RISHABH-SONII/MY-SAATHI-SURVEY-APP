import 'dart:io';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

class PdfViewerController extends GetxController {
  String pdfUrl = "";
  RxString localPath = "".obs;
  RxBool isLoading = true.obs;
  String appBarTittle = "";

  Future<void> loadPdf() async {
    final file = await downloadPdf(pdfUrl);
    if (file != null) {
      localPath.value = file.path;
      isLoading.value = false;
    }
  }

  Future<File?> downloadPdf(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final dir = await getApplicationDocumentsDirectory();
        final file = File("${dir.path}/document.pdf");
        await file.writeAsBytes(response.bodyBytes);
        print("file ${file}");
        return file;
      }
    } catch (e) {
      print("Error downloading PDF: $e");
    }
    return null;
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    appBarTittle = Get.arguments["appBarTittle"];
    pdfUrl = Get.arguments["url"];
    loadPdf();
  }
}