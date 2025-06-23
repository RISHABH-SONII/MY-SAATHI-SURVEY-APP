import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s4/t1m2s4_controller.dart';

class T1m2s4Bindings implements Bindings{
  @override
  void dependencies(){
    Get.put(T1m2s4Controller());
  }
}