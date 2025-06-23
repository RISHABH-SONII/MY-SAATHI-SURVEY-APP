// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:research_app/Track1/Module5/t1m5s13/t1m5s13_controller.dart';
// import 'package:research_app/components/commonButton.dart';
// import 'package:research_app/components/contentProvider.dart';
// import 'package:research_app/components/custom_appBar2.dart';
// import 'package:research_app/components/functions.dart';
// import 'package:research_app/components/mySnackbar.dart';
// import 'package:research_app/routes/appPages.dart';
// import 'package:research_app/utils/appextensions.dart';
//
// class T1m5s13 extends StatelessWidget {
//   T1m5s13({super.key});
//
//   final T1m5s13Controller controller = Get.put(T1m5s13Controller());
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: CustomAppBar2(
//         titleText: "Maintaining Progress",
//         isArrowBack: true,
//         actionIconName: Icons.home,
//         actionOnTap: () {
//           Get.offAllNamed(Routes.dashBoardScreen);
//         },
//         actionIconName2: Icons.help,
//         actionOnTap2: () {
//           MyFunctions.openWhatsApp(
//             phoneNumber: "919674308981",
//             // Use country code + number (no '+' sign)
//             message:
//                 "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
//           );
//         },
//       ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
//         child: CommonButton(
//           btnText: "Next",
//           onTap: () async {
//             if (controller.userId != null &&
//                 controller.activityDocRef != null) {
//               await controller.screenTimeService
//                   .logScreenExit(activityDocRef: controller.activityDocRef!);
//               Get.toNamed(Routes.t1M5S14);
//             }
//             else{
//               showSnackbar("Failed", "Something went wrong");
//             }
//           },
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _slotDefiner(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _slotDefiner() {
//     const List<String> headers = [
//       "Set a Specific Worry Slot",
//       "Note Worries as They Arise",
//       "Delay the Worry",
//       "Use the Worry Window",
//       "Stop After the Slot",
//     ];
//
//     const List<String> contents = [
//       "Choose a consistent time (e.g., 7:00–7:15 PM) as your official “worry window.” Keep it relatively short (10–15 minutes). do it at a place where you don't acess otherwise, like a chair that you only use at that time. avoid doing it on your bed or other places you frequently use.",
//       "When an anxious thought pops up outside your worry slot, briefly jot it down in a notebook or note app.Gently remind yourself: “I’ll deal with this at worry time.”",
//       "Return to your current activity, knowing you’ve “scheduled” that worry. Don’t try to solve it now; just acknowledge it and let it sit until your designated time.",
//       "When worry time comes, open your note of worries.Focus on each worry, asking yourself: “Is this something I can take action on or not?”If actionable, brainstorm a small step. If not, recognize you might need acceptance rather than a solution. You might notice that some worries are not anxiety-provoking anymore. Then cross them off- you don't need to think about that.",
//       "Once the slot ends, close your worry list. If new worries come up afterward, remind yourself they’ll wait until tomorrow’s worry time. If you feel residual anxiety, do a brief calming practice (like box breathing) to transition back.",
//     ];
//
//     return Column(
//       children: headers.asMap().entries.map((entry) {
//         int index = entry.key;
//         String header = entry.value;
//         String content = contents[index];
//
//         return Column(
//           children: [
//             ContentProvider(
//               isBold: true,
//               fontSize: 15,
//               content: header,
//             ),
//             5.kh,
//             ContentProvider(
//               content: content,
//             ),
//             10.kh,
//           ],
//         );
//       }).toList(),
//     );
//   }
// }
