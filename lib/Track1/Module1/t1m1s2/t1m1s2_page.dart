import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s2/t1m1s2_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s2 extends StatelessWidget {
  T1m1s2({super.key});

  final T1m1s2Controller controller = Get.put(T1m1s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Thought Patterns",
        isArrowBack: true,
        actionIconName: Icons.home,
        actionOnTap: () {
          Get.offAllNamed(Routes.dashBoardScreen);
        },
        actionIconName2: Icons.help,
        actionOnTap2: () {
          MyFunctions.openWhatsApp(
            phoneNumber: "919674308981",
            // Use country code + number (no '+' sign)
            message:
                "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t1M1S3);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }

          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // const ContentProvider(
            //   content: "The worries usually come with some kind of negative evaluation of either the environment or self even if there’s no actual evidence for the frequency or intensity of the outcome you have in mind.",
            // ),
            // 10.kh,
            // const ContentProvider(
            //   fontSize: 15,
            //   isRichText: true,
            //   richTextSegments: [
            //     {"For example, “what if I mess this up? ": false},
            //     {"Cause I always have messed important things up..\"": true},
            //   ],
            // ),
            // 10.kh,
            // const ContentProvider(
            //   fontSize: 15,
            //   isRichText: true,
            //   richTextSegments: [
            //     {"I can never fit in with them, ": false},
            //     {"I am sure they hate me.": true},
            //   ],
            // ),
            // 10.kh,
            // const ContentProvider(content: "You logically know they can't be 100% true, but pop up in the mind anyway. That's why It’s important to start identifying these, the situations it comes from, and the behaviors and emotions related to it.",)
            const ContentProvider(
              content: "Worries often come with negative self-talk.",
              isBold: true,
            ),
            10.kh,
            const ContentProvider(
                content:
                    "Even when there’s no real proof, your brain might still go:"),
            10.kh,
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"“What if I mess this up? I ": false},
                {"always ": true},
                {"ruin important things.”": true},
              ],
            ),
            10.kh,
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"“I’ll ": false},
                {"never ": true},
                {"fit in. ": false},
                {"I am sure they hate me.": true},
                {"”": false},
              ],
            ),
            10.kh,
            const ContentProvider(
              content: "You know these thoughts aren’t 100% true.",
            ),
            10.kh,
            const ContentProvider(
              content: "But they still show up.",
            ),
            10.kh,
            const ContentProvider(
              content: "That’s why it helps to:",
            ),
            5.kh,
            _bulletPointMaker("", "Notice these thoughts when they happen.",
                isDot: true),
            _bulletPointMaker("", "Track the situations they show up in.",
                isDot: true),
            _bulletPointMaker(
                "", "Pay attention to your emotions and behaviors that follow.",
                isDot: true),
          ],
        ),
      ),
    );
  }

  Widget _bullet(String label, {bool isLabelBold = true, bool isDot = true}) {
    return Row(
      children: [
        ContentProvider(
          content: isDot ? "•" : "-",
          fontSize: 20,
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

  Widget _bulletPointMaker(
    String label,
    String content, {
    bool isLabelBold = false,
    bool isDot = true,
    isSpace = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: EdgeInsets.only(top: 4.0, left: isSpace ? 2.0 : 0.0),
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
