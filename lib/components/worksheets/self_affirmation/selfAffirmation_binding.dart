import 'package:get/get.dart';
import 'package:research_app/components/worksheets/self_affirmation/selfAffirmation_controller.dart';

class SelfAffirmationBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => SelfAffirmationController());
  }
}