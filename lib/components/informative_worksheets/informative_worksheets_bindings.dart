import 'package:get/get.dart';
import 'package:research_app/components/informative_worksheets/informative_worksheets_controller.dart';

class InformativeWorksheetsBindings implements Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>InformativeWorksheetsController());
  }
}