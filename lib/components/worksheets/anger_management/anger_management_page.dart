import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/listPointFormatter.dart';
import 'package:research_app/components/worksheets/anger_management/anger_management_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class AngerManagement extends StatelessWidget {
  AngerManagement({super.key});

  final AngerManagementController controller =
      Get.put(AngerManagementController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Anger Management",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Anger Management",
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
                    "Urge surfing helps you notice intense emotional urges (like anger) without acting on them impulsively.",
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


  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "A) Recognize Anger Cues",
        ),
        5.kh,
        const ContentProvider(
          content:
              "What physical or mental signs do you notice when anger builds (e.g., clenched fists, racing heart, negative self-talk)?",
        ),
        10.kh,
        _bulletPointMaker("", "Anger Cues", isDot: true,isLabelBold: false),
        CommonTextField(
          controller: controller.angerCuesController,
          onChanged: (value) => controller.angerCuesController.text = value,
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
          content: "B) Practice Urge Surfing",
        ),
        5.kh,
        const ContentProvider(
          isRichText: true,
          richTextSegments: [
            {"Urge surfing ": true},
            {
              "is a technique for managing your unwanted behaviors. Rather than giving in to an urge, you will ride it out, like a surfer riding a wave. After a short time, the urge will pass on its own. This technique can be used to stop or reduce drug and alcohol use, emotional reactions such as \"blowing up\" when angry, gambling, and other unwanted behaviors.":
                  false
            },
          ],
        ),
        20.kh,
        Image.asset(
          "assets/images/PracticeUrgeSurfing_worksheet.png",
          fit: BoxFit.cover,
        ),
        ...controller.practiceUrgeSurfing.asMap().entries.map(
              (point) => Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: ListPointFormatter(
                  index: point.key + 1,
                  text: point.value,
                ),
              ),
            ),
        10.kh,
        _bulletPointMaker("", "Situation to try this:", isDot: true,isLabelBold: false),
        CommonTextField(
          controller: controller.situationToTryController,
          onChanged: (value) =>
              controller.situationToTryController.text = value,
        ),
        10.kh,
        _bulletPointMaker("", "How I'll remind myself to pause:", isDot: true,isLabelBold: false),
        CommonTextField(
          controller: controller.remindToPauseController,
          onChanged: (value) => controller.remindToPauseController.text = value,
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
          content: "C) Identify Healthier Outlets",
        ),
        5.kh,
        const ContentProvider(
          content:
              "List constructive ways to release or channel anger (e.g., writing, exercise, talking with a friend).",
        ),
        10.kh,
        CommonTextField(
          controller: controller.healthierOutletsController,
          onChanged: (value) =>
              controller.healthierOutletsController.text = value,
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
          content: "D) Create a Personal \"Calm Plan\"",
        ),
        5.kh,
        const ContentProvider(
          content: "What steps will you take the next time anger arises?",
        ),
        10.kh,
        CommonTextField(
          controller: controller.calmPlanController,
          onChanged: (value) => controller.calmPlanController.text = value,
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
          content: "E) Reflect on Outcomes",
        ),
        5.kh,
        const ContentProvider(content: "After trying urge surfing:"),
        10.kh,
        const ContentProvider(
          content: "How did it feel to let the anger wave pass?",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.feelAngerWaveController,
          onChanged: (value) => controller.feelAngerWaveController.text = value,
        ),
        20.kh,
        const ContentProvider(
          content: "Any improvements or challenges noticed?",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.improvementsChallengesController,
          onChanged: (value) =>
              controller.improvementsChallengesController.text = value,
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
