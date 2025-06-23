import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerPage/moodTracker_controller.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerQuestions/moodTrackerQuestions_controller.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/appextensions.dart';

class MoodTrackerQuestions extends StatelessWidget {
  MoodTrackerQuestions({super.key});

  MoodTrackerQuestionsController controller =
  Get.put(MoodTrackerQuestionsController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Mood Tracker Questions",
          onTap: () {
            Get.back();
          },
          isArrowBack: true,
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
          child: CommonButton(
            btnText: "Next",
            onTap: () async{
              Map<int, String> questionsMap = {};
              Map<int, String> answersMap = {};

              for (int i = 0; i < controller.relatedQuestions!.length; i++) {
                questionsMap[i] = controller.relatedQuestions![i]['question'];
                answersMap[i] = controller.answerControllers[i].text;
              }
             await saveMoodToFirestore(
                controller.moodData?['label'] ?? "Unknown",
                questions: questionsMap,
                answers: answersMap,
              );
              Get.find<MoodTrackerController>().fetchMoodDetails();
              Get.back();
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: Column(
              children: [
                // Mood Display Section
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.shade200,
                        blurRadius: 8,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (controller.moodData != null)
                        Image.asset(
                          controller.moodData!['image'],
                          height: 50,
                          width: 50,
                        ),
                      const SizedBox(width: 10),
                      ContentProvider(content: "Your mood: ${controller.moodData?['label'] ?? "Unknown"}",fontSize: 18,fontWeight: FontWeight.bold,),
                      // Text(
                      //   "Your mood: ${controller.moodData?['label'] ?? "Unknown"}",
                      //   style: const TextStyle(
                      //       fontSize: 18, fontWeight: FontWeight.bold),
                      // ),
                    ],
                  ),
                ),
                20.kh,

                // Questions List
                if (controller.relatedQuestions != null &&
                    controller.relatedQuestions!.isNotEmpty)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: controller.relatedQuestions?.length ?? 0,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: Container(
                          decoration: const BoxDecoration(
                              color: scaffoldColor,
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            boxShadow: [
                              BoxShadow(color: boxShadowColor,blurRadius: 5)
                            ]
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 10, horizontal: 10),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ContentProvider(
                                  fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    content: controller.relatedQuestions![index]['question']),
                                10.kh, // Adjust the height as needed
                              ],
                            ),
                            subtitle: CommonTextField(
                              hintText: controller.relatedQuestions![index]['hint'],
                              controller: controller.answerControllers[index],
                            ),
                          ),
                        ),
                      );
                    },
                  )
                else
                  const ContentProvider(
                    content: "No questions available for this mood.",
                    fontSize: 16,
                    color: Colors.grey,
                  )
                  // const Text(
                  //   "No questions available for this mood.",
                  //   style: TextStyle(fontSize: 16, color: Colors.grey),
                  // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

