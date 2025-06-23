import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/dashboard_module/pages/journaling_module/journaling_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class JournalingPage extends StatelessWidget {
  JournalingPage({super.key});

  final JournalingController controller = Get.put(JournalingController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        floatingActionButton: Obx((){
          return controller.todayPrompt.value.isEmpty ? CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: controller.showLoader.value
                ? null
                : () {
              FocusScope.of(context).unfocus();
              controller.saveToFireStore();
            },
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: controller.showLoader.value
                  ? const SizedBox(
                height: 24,
                width: 24,
                child: Center(
                  child: CircularProgressIndicator(
                    color: scaffoldColor,
                    strokeWidth: 2.5,
                  ),
                ),
              )
                  : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check,
                      color: scaffoldColor, size: 20),
                  5.kw,
                  const ContentProvider(
                    content: "Save",
                    color: scaffoldColor,
                  ),
                ],
              ),
            ),
          ):
              const SizedBox();
        }),
        body: SingleChildScrollView(
          child: Obx(
            () {
              final hasTodayPrompt = controller.todayPrompt.isEmpty;
              final hasPromptHistory = controller.promptDataList.isNotEmpty;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding:
                        EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0),
                    child: ContentProvider(
                      letterSpacing: 0,
                      fontWeight: FontWeight.w700,
                      content:
                          "Write freely. Your private space to pause, process, and reflect. If nothing comes up immediately, you can use the prompts!",
                    ),
                  ),
                  Visibility(
                    visible: controller.todayPrompt.isEmpty,
                    child: const Padding(
                      padding: EdgeInsets.only(left: 16.0, top: 16.0),
                      child: ContentProvider(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        content: "Today's Prompt",
                      ),
                    ),
                  ),
                  Visibility(
                    visible: controller.todayPrompt.isEmpty,
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: const BoxDecoration(
                          color: scaffoldColor,
                          border: Border(
                            left: BorderSide(color: themeColor, width: 1.0),
                            top: BorderSide(color: themeColor, width: 1.0),
                            bottom: BorderSide(color: themeColor, width: 1.0),
                          ),
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              topLeft: Radius.circular(10)),
                        ),
                        child: ContentProvider(
                          content: MyFunctions.getFormattedToday(),
                          color: contentTextColor.withAlpha(220),
                          fontWeight: FontWeight.w500,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                  if (hasTodayPrompt) _buildPromptTaker(),
                  const Padding(
                    padding:
                        EdgeInsets.only(left: 16.0, right: 16.0, top: 16.0,bottom: 16.0),
                    child: ContentProvider(
                      content: "Your Recent Journal History",
                      color: contentTextColor,
                      align: TextAlign.center,
                      isBold: true,
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                    ),
                  ),
                  if (hasPromptHistory)
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
                      child: Column(
                        children: [
                          _promptList(),
                        ],
                      ),
                    )
                  else
                    Center(
                      child: Container(
                        padding: const EdgeInsets.only(
                            top: 100, left: 50, right: 50, bottom: 0),
                        child: ContentProvider(
                          content:
                              "No Journal History Yet. Start By Entering Your Prompt Above!",
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          isBold: true,
                          color: Colors.grey.shade600,
                          align: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildPromptTaker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: 350,
            child: ContentProvider(
              content: controller.selectedPrompt.value,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: CommonTextField(
            hintText: "Write here...",
            maxLines: 5,
            controller: controller.userPromptEntry,
            onChanged: (value) => controller.userPromptEntry.text = value,
          ),
        ),
      ],
    );
  }

  Widget _promptList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.promptDataList.length,
      itemBuilder: (context, index) {
        var promptEntry = controller.promptDataList[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: scaffoldColor,
              boxShadow: [BoxShadow(color: boxShadowColor, blurRadius: 10)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: themeColor,
                  borderRadius: BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                ),
                width: double.infinity,
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0,bottom: 8.0),
                child: ContentProvider(
                  color: scaffoldColor,
                  content: "${promptEntry['date'] ?? ''}",
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 0.0,bottom: 0.0),
                decoration: const BoxDecoration(
                  color: scaffoldColor,
                  borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10),bottomRight: Radius.circular(10)),
                ),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 0, horizontal: 2),
                  title: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.conversation_bubble,
                        size: 20,
                      ),
                      10.kw,
                      ContentProvider(
                        fontSize: 15,
                        content: promptEntry["prompt_answer"],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
