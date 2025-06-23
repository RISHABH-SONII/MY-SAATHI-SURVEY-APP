import 'package:get/get.dart';
import 'package:research_app/utils/user_preferences.dart';

class Track3DetailController extends GetxController{
  var userName = "".obs;
  @override
  void onInit() async{
    super.onInit();
    userName.value = (await UserPref().getNickName())!;
  }
  @override
  void dispose() {
    super.dispose();
  }
}