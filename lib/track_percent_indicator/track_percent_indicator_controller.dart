import 'package:get/get.dart';

class TrackPercentIndicatorController extends GetxController{
  final RxMap result = {}.obs;
  RxList<String> trackPages = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    result.value = Get.arguments ?? {};
    trackPages.value = [
      "(Track 1 ) Managing Worry: ${result['Managing Worry']?.toStringAsFixed(1) ?? '0'}%",
      "(Track 2) Overcoming Negativity: ${result['Overcoming Negativity']?.toStringAsFixed(1) ?? '0'}%",
      "(Track 3) Mastering Emotions: ${result['Mastering Emotions']?.toStringAsFixed(1) ?? '0'}%"
    ];
    print("Result Value: $result");
  }
}