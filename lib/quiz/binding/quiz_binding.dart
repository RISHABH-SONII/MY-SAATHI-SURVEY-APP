import 'package:get/get.dart';
import 'package:research_app/quiz/controller/quiz_controller.dart';

class QuizBinding implements Bindings{
  @override
  void dependencies() {
   Get.lazyPut<QuizController>(() => QuizController(),);
  }

}