import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s5/category_Description/category_description_controller.dart';

class CategoryDescriptionBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CategoryDescriptionController());
  }
}