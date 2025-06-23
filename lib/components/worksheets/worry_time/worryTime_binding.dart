import 'package:get/get.dart';
import 'package:research_app/components/worksheets/worry_time/worryTime_controller.dart';

class WorryTimeBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => WorryTimeController());
  }
}