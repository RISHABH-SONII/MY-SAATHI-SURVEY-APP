import 'package:get/get.dart';

class AdminSudsController extends GetxController{
  final List<String> headings = [
    "1. If the latter SUDS score is higher",
    "2. If the latter SUDS score is the same",
    "3. If the latter SUDS score is lower",
  ];
  final List<String> contents = [
    "Your distress level rose a bit—this can happen when you first try new techniques or think deeply about your issues. The important part is that you’re checking in with yourself and practicing. Let’s keep building on this awareness and continue exploring ways to help you feel more at ease.",
    "Your distress level didn’t change this time, and that’s perfectly okay. Sometimes it takes a few practices before you notice a difference. Every check-in is a step forward in understanding what works for you—keep at it!",
    "Your distress level went down—well done! Even a slight decrease can mean you’re learning to handle things more calmly. Celebrate this progress, and remember that each time you practice, you’re strengthening your ability to manage your problems.",
  ];
}