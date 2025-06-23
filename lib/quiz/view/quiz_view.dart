import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/quiz/controller/quiz_controller.dart';
import '../model/question_model.dart';

class QuizScreen extends StatelessWidget {
   QuizScreen({super.key});
QuizController controller = Get.put(QuizController());
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
        title: const Text(
          "Quiz",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold,color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: themeColor,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Obx(() => Text(
              "${controller.currentIndex.value + 1}/${controller.questions.length}",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white),
            )),
          ),
        ],
      ),

      body: PageView.builder(
        controller: controller.pageController,
        itemCount: controller.questions.length,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          Question question = controller.questions[index];
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.question,
                    textAlign: TextAlign.start,
                    style:  GoogleFonts.inter(
                        fontWeight: FontWeight.bold,
                        fontSize: 22),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(question.answers.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 5),
                      child: InkWell(
                        onTap: (){
                          controller.selectedOptionIndices[index] = i;
                          controller.checkAnswer();
                        },
                          child: Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                              color: themeColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10)
                            ),

                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Text(question.answers[i],textAlign: TextAlign.start,style: GoogleFonts.inter(
                                  fontSize: 16),),
                            ))),
                    );
                  }),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
