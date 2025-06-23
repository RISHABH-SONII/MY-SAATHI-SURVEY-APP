import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/stress_managment/stressManagement_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class StressManagement extends StatelessWidget {
  StressManagement({super.key});

  final StressManagementController controller =
  Get.put(StressManagementController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText:
          "Stress Management",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content:
                "Stress Management",
                isBold: true,
                fontSize: 17,
              ),
              10.kh,
              const ContentProvider(
                content: "Purpose",
                isBold: true,
                fontSize: 17,
              ),
              10.kh,
              const ContentProvider(
                content:
                "Stress is a natural response to challenges. Learning to manage it can improve health and mental well-being.",
              ),
              10.kh,
              const ContentProvider(
                isBold: true,
                fontSize: 17,
                content: "Worksheet Overview",
              ),
              5.kh,
              ...List.generate(controller.worksheetOverview.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 2.0, top: 10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${index + 1}. ",
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      Expanded(
                        child: ContentProvider(
                            content: controller.worksheetOverview[index]),
                      )
                    ],
                  ),
                );
              }),
              20.kh,
              const CustomDivider(),
              20.kh,
              _aSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _bSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _cSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _dSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _eSection(),
              20.kh,
              CommonButton(
                btnText: "Save Answers",
                onTap: () async {
                  await controller.saveDataToFireStore();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _bullet(String label) {
  //   return Row(
  //     children: [
  //       const ContentProvider(
  //         content: "•",
  //         fontSize: 25,
  //         isBold: true,
  //       ),
  //       5.kw,
  //       ContentProvider(
  //         content: label,
  //         isBold: true,
  //       ),
  //     ],
  //   );
  // }

  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "A) Identify Stress Triggers",
        ),
        5.kh,
        const ContentProvider(
          content: "List the top triggers that cause you stress (e.g., tests, deadlines, family expectations).",
        ),
        5.kh,
        CommonTextField(
          controller: controller.stressTriggersController,
          onChanged: (value) => controller.stressTriggersController.text = value,
        ),
      ],
    );
  }

  Widget _bSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "B) Learn Coping Strategies",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Brainstorm or research 2–3 strategies to handle each trigger.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Trigger:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.copingTriggerController,
          onChanged: (value) => controller.copingTriggerController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Possible Strategies:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.copingStrategiesController,
          onChanged: (value) => controller.copingStrategiesController.text = value,
        ),
      ],
    );
  }

  Widget _cSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "C) Practice Relaxation Techniques",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Examples include deep breathing, meditation, or muscle relaxation. Write one you’d like to try:",
        ),
        10.kh,
        _bulletPointMaker("",
            "Technique:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.relaxationTechniqueController,
          onChanged: (value) => controller.relaxationTechniqueController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "When and how often I’ll practice:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.practicePlanController,
          onChanged: (value) => controller.practicePlanController.text = value,
        ),
      ],
    );
  }

  Widget _dSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "D) Plan Ongoing Self-Care",
        ),
        5.kh,
        const ContentProvider(
          align: TextAlign.justify,
          letterSpacing: 0,
          content:
          "What regular habits (e.g., exercise, hobbies, journaling) keep stress in check?",
        ),
        5.kh,
        _bulletPointMaker("",
            "My self-care list:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.selfCareListController,
          onChanged: (value) => controller.selfCareListController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Daily or weekly routine:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.routineController,
          onChanged: (value) => controller.routineController.text = value,
        ),
      ],
    );
  }

  Widget _eSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "E) Reflect on Results",
        ),
        5.kh,
        const ContentProvider(
          content:
          "After a week or two, note what worked and what didn’t:",
        ),
        5.kh,
        _bulletPointMaker("",
            "What reduced my stress effectively?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.effectiveReductionController,
          onChanged: (value) => controller.effectiveReductionController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What I want to improve:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.improvementGoalsController,
          onChanged: (value) => controller.improvementGoalsController.text = value,
        ),
      ],
    );
  }

  Widget _bullet(String label, {bool isLabelBold = true, bool isDot = true}) {
    return Row(
      children: [
        ContentProvider(
          content: isDot ? "•" : "-",
          fontSize: 25,
          isBold: true,
        ),
        5.kw,
        ContentProvider(
          content: label,
          isBold: isLabelBold,
        ),
      ],
    );
  }

  Widget _bulletPointMaker(String label, String content,
      {bool isLabelBold = false, bool isDot = true,isSpace = false,}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: EdgeInsets.only(top: 8.0,left: isSpace ? 2.0 : 0.0),
            child: ContentProvider(
              isBold: isLabelBold,
              letterSpacing: 0,
              content: content,
            ),
          ),
        ),
      ],
    );
  }
}
