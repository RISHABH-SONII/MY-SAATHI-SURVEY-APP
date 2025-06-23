import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/being_assertive/beingAssertive_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class BeingAssertive extends StatelessWidget {
  BeingAssertive({super.key});

  final BeingAssertiveController controller =
  Get.put(BeingAssertiveController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText:
          "Assertively Address Interpersonal Conflicts",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content:
                "Assertively Address Interpersonal Conflicts",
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
                "Being assertive—rather than passive or aggressive—helps maintain respect for yourself and others, even during disagreements.",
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
              const CustomDivider(),
              20.kh,
              const ContentProvider(
                content: "Remember - the opposite person may not always communicate in the nicest way or a constructive way. That doesn’t mean that you also have to respond in a similar way to them. Keep on practicing being assertive and things will work out even other's make your job difficult from time to time :)",
              ),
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
          content: "A) Recognize Communication Styles:",
        ),
        5.kh,
        Image.asset("assets/images/being_assertive_worksheet_case_a.png",height: 280,width: 250,),
        5.kh,
        const ContentProvider(
          content: "Briefly define or give an example of each style, in your words. What does this look like in people?",
        ),
        5.kh,
        const ContentProvider(
          content: "Passive",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.passiveController,
          onChanged: (value) => controller.passiveController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Aggressive",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.aggressiveController,
          onChanged: (value) => controller.aggressiveController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Assertive",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.assertiveController,
          onChanged: (value) => controller.assertiveController.text = value,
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
          content: "B) Practice “I-Statements”",
        ),
        5.kh,
        const ContentProvider(
          content:
          "\"I\" statements are a way of expressing your feelings and needs without blaming or sounding accusatory, focusing on your own perspective and experience instead of the other person's actions. They start with \"I\" and help foster more constructive communication.",
        ),
        5.kh,
        const ContentProvider(
          isRichText: true,
          richTextSegments: [
            {"Use the formula: ": false},
            {
              "I feel [emotion] when [situation] because [reason]. I need/want [request].": true
            },
          ],
        ),
        _bulletPointMaker("",
            "Example 1:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.iStatement1Controller,
          onChanged: (value) => controller.iStatement1Controller.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Example 2:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.iStatement2Controller,
          onChanged: (value) => controller.iStatement2Controller.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Example 3:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.iStatement3Controller,
          onChanged: (value) => controller.iStatement3Controller.text = value,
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
          content: "C) Learn Active Listening",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Active listening is the practice of paying close attention to what someone is saying, understanding what they mean, and responding to them. It involves making a conscious effort to hear and understand the whole message, rather than just passively hearing it. List 2–3 behaviors that you do, that make someone feel heard.",
        ),
        10.kh,
        CommonTextField(
          controller: controller.activeListeningBehaviorsController,
          onChanged: (value) => controller.activeListeningBehaviorsController.text = value,
        ),
        10.kh,
        const ContentProvider(
          content: "In pairs or small groups, practice listening and summarizing each other’s points.",
        ),
        10.kh,
        _bulletPointMaker("",
            "Summary of other person's perspective:",
            isDot: true),
        2.kh,
        const ContentProvider(
          content: "“So, what I hear you saying is…”",
        ),
        5.kh,
        CommonTextField(
          controller: controller.summaryController,
          onChanged: (value) => controller.summaryController.text = value,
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
          content: "D) Role-Play Scenarios",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Think of a mild conflict scenario (e.g., a group project disagreement). Outline it below, then write how you’d respond assertively.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Scenario:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.rolePlayScenarioController,
          onChanged: (value) => controller.rolePlayScenarioController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Assertive Response:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.assertiveResponseController,
          onChanged: (value) => controller.assertiveResponseController.text = value,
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
          content: "E) Reflect and Set Goals",
        ),
        5.kh,
        _bulletPointMaker("",
            "When can I apply assertiveness in the near\nfuture?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.applyAssertivenessController,
          onChanged: (value) => controller.applyAssertivenessController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Personal goal:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.personalGoalController,
          onChanged: (value) => controller.personalGoalController.text = value,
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
