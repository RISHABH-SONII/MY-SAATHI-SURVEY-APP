import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/building_resilience/building_resilience_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class BuildingResilience extends StatelessWidget {
  BuildingResilience({super.key});

  final BuildingResilienceController controller =
      Get.put(BuildingResilienceController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Building Resilience",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Building Resilience",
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
                    "Resilience is the ability to bounce back from setbacks and adapt to challenges.",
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
          content: "A) Identify Past Resilience",
        ),
        5.kh,
        const ContentProvider(
          content: "Think of a time you faced a big challenge and overcame it.",
        ),
        10.kh,
        _bulletPointMaker("",
            "Challenge:",
            isDot: true),
        CommonTextField(
          controller: controller.challengeController,
          onChanged: (value) => controller.challengeController.text = value,
        ),
        10.kh,
        _bulletPointMaker("",
            "How I overcame it:",
            isDot: true),
        CommonTextField(
          controller: controller.overcomeController,
          onChanged: (value) => controller.overcomeController.text = value,
        ),
        10.kh,
        _bulletPointMaker("",
            "What I learned:",
            isDot: true),
        CommonTextField(
          controller: controller.learnedController,
          onChanged: (value) => controller.learnedController.text = value,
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
          content: "B) Recognize Current Strengths",
        ),
        5.kh,
        const ContentProvider(
          content: "List personal qualities that help you handle adversity.",
        ),
        10.kh,
        CommonTextField(
          controller: controller.currentStrengthsController,
          onChanged: (value) => controller.currentStrengthsController.text = value,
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
          content: "C) Reframe Challenges",
        ),
        5.kh,
        const ContentProvider(
          content: "How can you view setbacks as opportunities for growth?",
        ),
        10.kh,
        _bulletPointMaker("Example: ",
            "“This difficulty can help me develop problem-solving skills.”",
            isDot: true),
        _bulletPointMaker("",
            "Personal Reframe:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.personalReframeController,
          onChanged: (value) => controller.personalReframeController.text = value,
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
          content: "D) Develop a Coping Toolkit",
        ),
        5.kh,
        const ContentProvider(
          content: "Include things like mindfulness, talking with a mentor, journaling, exercise, etc.",
        ),
        5.kh,
        _bulletPointMaker("",
            "My Toolkit:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.copingToolkitController,
          onChanged: (value) => controller.copingToolkitController.text = value,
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
          content: "E) Review Personal Growth",
        ),
        5.kh,
        const ContentProvider(content: "After using these techniques for a while:"),
        5.kh,
        _bulletPointMaker("",
            "Which resilience strategies helped the most?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.helpfulStrategiesController,
          onChanged: (value) => controller.helpfulStrategiesController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What will I keep doing to stay strong?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.keepDoingController,
          onChanged: (value) => controller.keepDoingController.text = value,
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
      {bool isLabelBold = false, bool isDot = true}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0),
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
