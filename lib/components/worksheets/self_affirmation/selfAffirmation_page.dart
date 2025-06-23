import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/self_affirmation/selfAffirmation_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class SelfAffirmation extends StatelessWidget {
  SelfAffirmation({super.key});

  final SelfAffirmationController controller =
  Get.put(SelfAffirmationController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Self-Affirmation",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Self-Affirmation",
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
                "Positive self-affirmations can challenge negative self-talk and boost self-esteem.",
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
          content: "A) Identify Negative Self-Talk",
        ),
        5.kh,
        const ContentProvider(
          content: "List 2–3 critical thoughts you have about yourself.",
        ),
        5.kh,
        CommonTextField(
          controller: controller.negativeSelfTalkController,
          onChanged: (value) => controller.negativeSelfTalkController.text = value,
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
          content: "B) Craft Affirmations",
        ),
        5.kh,
        const ContentProvider(
          content: "For each negative thought, write a positive counter-statement.",
        ),
        5.kh,
        const ContentProvider(
          content: "Negative Thought",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.negativeThoughtController1,
          onChanged: (value) => controller.negativeThoughtController1.text = value,
        ),
        5.kh,
        CommonTextField(
          controller: controller.negativeThoughtController2,
          onChanged: (value) => controller.negativeThoughtController2.text = value,
        ),
        5.kh,
        CommonTextField(
          controller: controller.negativeThoughtController3,
          onChanged: (value) => controller.negativeThoughtController3.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Positive Affirmation",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.positiveAffirmationController1,
          onChanged: (value) => controller.positiveAffirmationController1.text = value,
        ),
        5.kh,
        CommonTextField(
          controller: controller.positiveAffirmationController2,
          onChanged: (value) => controller.positiveAffirmationController2.text = value,
        ),
        5.kh,
        CommonTextField(
          controller: controller.positiveAffirmationController3,
          onChanged: (value) => controller.positiveAffirmationController3.text = value,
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
          content: "C) Practice Consistently",
        ),
        5.kh,
        const ContentProvider(
          content: "When will you repeat these affirmations? (e.g., morning, before a test)",
        ),
        10.kh,
        _bulletPointMaker("",
            "My plan:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.planController,
          onChanged: (value) => controller.planController.text = value,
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
          content: "D) Observe Changes",
        ),
        5.kh,
        const ContentProvider(
          content:
          "After a week or two:",
        ),
        5.kh,
        _bulletPointMaker("",
            "How do I feel when I say my affirmations?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.feelingDuringAffirmationController,
          onChanged: (value) => controller.feelingDuringAffirmationController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Any shifts in my self-confidence?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.selfConfidenceShiftController,
          onChanged: (value) => controller.selfConfidenceShiftController.text = value,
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
          content: "E) Reinforce Success",
        ),
        5.kh,
        _bulletPointMaker("",
            "Which affirmation had the biggest impact? Why?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.biggestImpactAffirmationController,
          onChanged: (value) => controller.biggestImpactAffirmationController.text = value,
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
      {bool isLabelBold = false, bool isDot = true,isGuiltShame = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: isGuiltShame ? 1 : 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: isGuiltShame ? 4 : 15,
          child: Padding(
            padding: EdgeInsets.only(top: 8.0,left: isGuiltShame ? 4.0 : 0.0),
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
