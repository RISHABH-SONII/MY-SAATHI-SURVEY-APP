import 'package:get/get.dart';
import 'package:research_app/components/FAQS/faq_controller.dart';

class FaqsBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => FaqController());
  }
}