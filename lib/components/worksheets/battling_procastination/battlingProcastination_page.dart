import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/listPointFormatter.dart';
import 'package:research_app/components/worksheets/battling_procastination/battlingProcastination_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class BattlingProcastination extends StatelessWidget {
  BattlingProcastination({super.key});

  final BattlingProcastinationController controller =
      Get.put(BattlingProcastinationController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Battling Procrastination",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Battling Procrastination",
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
                    "Procrastination can arise from various factors—fear of failure, boredom, feeling overwhelmed, perfectionism, and more. Recognizing and addressing the deeper reasons behind procrastination is the first step toward breaking the cycle.",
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
          content: "A) Recognize the Procrastination Signs",
        ),
        5.kh,
        const ListPointFormatter(index: 1, text: "List a recent situation where you found yourself procrastinating (e.g., studying for a test, writing a paper, cleaning your room)"),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.recentProcrastinationController,
            onChanged: (value) =>
                controller.recentProcrastinationController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(index: 2, text: "What did you do instead? (e.g : checking social media, chatting with friends, daydreaming)"),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.didInsteadController,
            onChanged: (value) => controller.didInsteadController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(index: 3, text: "How did you feel during and after procrastinating?"),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.feelAfterProcrastinatingController,
            onChanged: (value) =>
                controller.feelAfterProcrastinatingController.text = value,
          ),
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
          content: "B) Identify and Address Underlying Causes",
        ),
        10.kh,
        const ContentProvider(
          isRichText: true,
          richTextSegments: [
            {"Step 1: ": true},
            {"Identify Possible Causes": false},
          ],
        ),
        5.kh,
        const ListPointFormatter(
          index: 1,
          text:
              "Why do you think you procrastinated? (Check all that apply or add your own)",
          isbold: true,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 35.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _bulletPointMaker("",
                  "Fear of failure (e.g., “What if I can’t do it perfectly?”)",
                  isDot: true),
              2.kh,
              _bulletPointMaker("",
                  "Feeling overwhelmed by the size or complexity of the task",
                  isDot: true),
              2.kh,
              _bulletPointMaker("", "Lack of interest or motivation",
                  isDot: true),
              2.kh,
              _bulletPointMaker("",
                  "Perfectionism (“I can’t start unless I do it flawlessly”)",
                  isDot: true),
              2.kh,
              _bulletPointMaker("",
                  "Unclear instructions or goals (e.g., “I don’t know exactly what’s expected”)",
                  isDot: true),
              2.kh,
              _bulletPointMaker("", "Feeling tired or lacking energy",
                  isDot: true),
              2.kh,
              _bulletPointMaker("", "Poor time-management skills", isDot: true),
              2.kh,
              _bulletPointMaker("", "Other : -", isDot: true),
              2.kh,
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 13.0),
          child: CommonTextField(
            controller: controller.otherCausesController,
            onChanged: (value) => controller.otherCausesController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 2,
          text:
              "Write a few sentences describing how these reasons apply to you:",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 13.0),
          child: CommonTextField(
            controller: controller.reasonsApplyController,
            onChanged: (value) =>
                controller.reasonsApplyController.text = value,
          ),
        ),
        20.kh,
        const ContentProvider(
          isRichText: true,
          richTextSegments: [
            {"Step 2: ": true},
            {"Brainstorm Ways to Address Each Cause": false},
          ],
        ),
        5.kh,
        const ContentProvider(
          fontWeight: FontWeight.w600,
          content:
              "Use the table below to connect the cause(s) you checked to possible solutions or strategies.",
        ),
        20.kh,
        Image.asset("assets/images/battlingProcastination.png"),
        20.kh,
        const ContentProvider(
          content: "My Main Cause #1:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.mainCause1Controller,
          onChanged: (value) => controller.mainCause1Controller.text = value,
          // hintText: "Strategy:",
        ),
        10.kh,
        const ContentProvider(
          content: "My Main Cause #2:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.mainCause2Controller,
          onChanged: (value) => controller.mainCause2Controller.text = value,
          // hintText: "Strategy:",
        ),
        10.kh,
        const ContentProvider(
          content: "My Main Cause #3:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.mainCause3Controller,
          onChanged: (value) => controller.mainCause3Controller.text = value,
          // hintText: "Strategy:",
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
          content: "C) Plan an Anti-Procrastination Strategy",
        ),
        10.kh,
        const ListPointFormatter(
          index: 1,
          text: "Break the Task into Smaller Steps",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "Task:", isLabelBold: true),
              2.kh,
              CommonTextField(
                controller: controller.taskController,
                onChanged: (value) => controller.taskController.text = value,
              ),
              5.kh,
              _bulletPointMaker("", "Mini-step 1:", isLabelBold: true),
              2.kh,
              CommonTextField(
                controller: controller.miniStep1Controller,
                onChanged: (value) => controller.miniStep1Controller.text = value,
              ),
              5.kh,
              _bulletPointMaker("", "Mini-step 2:", isLabelBold: true),
              2.kh,
              CommonTextField(
                controller: controller.miniStep2Controller,
                onChanged: (value) => controller.miniStep2Controller.text = value,
              ),
              5.kh,
              _bulletPointMaker("", "Mini-step 3:", isLabelBold: true),
              2.kh,
              CommonTextField(
                controller: controller.miniStep3Controller,
                onChanged: (value) => controller.miniStep3Controller.text = value,
              ),
            ],
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 2,
          text: "Set Short, Specific Goals",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 35.0),
          child: Column(
            children: [
              _bulletPointMaker("",
                  "Example: “Work on mini-step 1 for 20 minutes this afternoon at 4 pm.”",
                  isDot: true),
              _bulletPointMaker("", "My short-term goal:", isDot: true),
            ],
          ),
        ),
        2.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0, right: 13.0),
          child: CommonTextField(
            controller: controller.shortTermGoalController,
            onChanged: (value) =>
                controller.shortTermGoalController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 3,
          text: "Choose a Time-Management Method",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "Pomodoro Technique (focus for 25 minutes, then take a 5-minute break)", isDot: true),
              2.kh,
              _bulletPointMaker("", "Time Blocking (schedule specific blocks for the task)", isDot: true),
              2.kh,
              _bulletPointMaker("", "Priority List/Eisenhower Matrix (categorizing tasks by urgency & importance)", isDot: true),
              2.kh,
              _bulletPointMaker("", "Other : -", isDot: true),
            ],
          ),
        ),
        2.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.otherTimeManagementController,
            onChanged: (value) =>
                controller.otherTimeManagementController.text = value,
          ),
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13.0),
          child: _bulletPointMaker2(
            "",
            "Choose a time management method (to know more about these methods , you can also see the Time management worksheet.)",
            isDot: true,
            linkText: "Time management worksheet.",
            description: ").",
            onLinkTap: () {
              Get.toNamed(Routes.timeManagement);
            },
          ),
        ),

        5.kh,
        10.kh,
        const ListPointFormatter(
          index: 4,
          text: "Implementation Plan:",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.implementationPlanController,
            onChanged: (value) =>
                controller.implementationPlanController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 5,
          text: "Accountability Partner or Tool",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: _bulletPointMaker("", "Who or what will keep you accountable? (e.g., a friend, teacher, family member, or app)", isDot: true),
              ),
              7.kh,
              CommonTextField(
                controller: controller.accountabilityController,
                onChanged: (value) => controller.accountabilityController.text = value,
              ),
            ],
          ),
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
          content: "D) Implement and Evaluate",
        ),
        10.kh,
        const ListPointFormatter(
          index: 1,
          text: "Implementation Log (Use daily or weekly):",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "Date/Time:", isDot: true,isLabelBold: true),
              CommonTextField(
                controller: controller.dateTimeController,
                onChanged: (value) => controller.dateTimeController.text = value,
              ),
              2.kh,
              _bulletPointMaker("", "Task or Mini-step:", isDot: true,isLabelBold: true),
              CommonTextField(
                controller: controller.taskOrMiniStepController,
                onChanged: (value) =>
                controller.taskOrMiniStepController.text = value,
              ),
              2.kh,
              _bulletPointMaker("", "Completed? (Yes/No/Partially):", isDot: true,isLabelBold: true),
              CommonTextField(
                controller: controller.completedController,
                onChanged: (value) => controller.completedController.text = value,
              ),
              2.kh,
              _bulletPointMaker("", "Notes on how it felt:", isDot: true,isLabelBold: true),
              CommonTextField(
                controller: controller.notesFeelController,
                onChanged: (value) => controller.notesFeelController.text = value,
              ),
            ],
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 2,
          text:
              "Barriers: Did anything get in the way? How did you address it?",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.barriersController,
            onChanged: (value) => controller.barriersController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 3,
          text: "Successes: What went well?",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.successesController,
            onChanged: (value) => controller.successesController.text = value,
          ),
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
          content: "E) Reflect on Progress and Adjust",
        ),
        10.kh,
        const ListPointFormatter(
          index: 1,
          text: "How well did you address the underlying cause(s)?",
          isbold: true,
        ),
        2.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "Were the strategies effective? Why or why not?", isDot: true,isLabelBold: false),
              5.kh,
              CommonTextField(
                controller: controller.strategiesEffectiveController,
                onChanged: (value) =>
                controller.strategiesEffectiveController.text = value,
              ),
            ],
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 2,
          text: "Overall, did your procrastination decrease?",
          isbold: true,
        ),
        2.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "Significantly", isDot: true,isLabelBold: false),
              2.kh,
              _bulletPointMaker("", "Somewhat", isDot: true,isLabelBold: false),
              2.kh,
              _bulletPointMaker("", "Not much (yet)", isDot: true,isLabelBold: false),
            ],
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 3,
          text: "Adjustments: What will you change or keep the same next time?",
          isbold: true,
        ),
        5.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: CommonTextField(
            controller: controller.adjustmentsController,
            onChanged: (value) => controller.adjustmentsController.text = value,
          ),
        ),
        10.kh,
        const ListPointFormatter(
          index: 4,
          text: "Long-Term Strategy:",
          isbold: true,
        ),
        2.kh,
        Padding(
          padding: const EdgeInsets.only(left: 13.0,right: 13.0),
          child: Column(
            children: [
              _bulletPointMaker("", "What did you learn about your procrastination habits?", isDot: true,isLabelBold: false),
              5.kh,
              CommonTextField(
                controller: controller.learnedController,
                onChanged: (value) => controller.learnedController.text = value,
              ),
              5.kh,
              _bulletPointMaker("", "How can you maintain the positive momentum you’ve gained?", isDot: true,isLabelBold: false),
              5.kh,
              CommonTextField(
                controller: controller.maintainMomentumController,
                onChanged: (value) =>
                controller.maintainMomentumController.text = value,
              ),
            ],
          ),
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

  Widget _bulletPointMaker2(String label,String content, {String? description,bool isLabelBold = false,bool isDot = false, String? linkText, VoidCallback? onLinkTap}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  letterSpacing: 0,
                  color: contentTextColor.withAlpha(220),
                  fontWeight: FontWeight.normal,
                  height: 0,
                ),
                children: [
                  TextSpan(text: content.split(linkText ?? "").first),
                  if (linkText != null && onLinkTap != null)
                    TextSpan(
                      text: linkText,
                      style: const TextStyle(
                        color: Colors.blue,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = onLinkTap,
                    ),
                  if (linkText != null)
                    TextSpan(text: description?.split(linkText).last),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

}
