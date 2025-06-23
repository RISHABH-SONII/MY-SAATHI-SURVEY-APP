import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s9/soothing_activities/soothing_activities_controller.dart';

class SoothingActivitiesBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=> SoothingActivitiesController());
  }

}