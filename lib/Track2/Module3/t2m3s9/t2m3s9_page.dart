import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s9/t2m3s9_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m3s9 extends StatelessWidget {
  T2m3s9({super.key});

  final T2m3s9Controller controller = Get.put(T2m3s9Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Pleasure and Mastery",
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
              Get.toNamed(Routes.t2M3S10);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeadingProvider(
                content:
                    "Things to be kept in mind while rating a scheduled activity:",
                fontSize: 15,
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Rate based on your current mood. ": true},
                  {
                    "Assign a Pleasure (P) and Mastery (M) score right after each activity to prevent negative thoughts from overshadowing your accomplishment. If it's the opposite for you ( feeling down immediately after an activity, revisit it after some time to see how it feels.":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Focus on how the activity felt, ": true},
                  {
                    "rather than how much you actually achieved. For example, if you attempt an activity that doesn't have the desired results, but you still felt good and put a lot of effort in it- you can rate both pleasure and mastery on that activity.":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Acknowledge your efforts! ": true},
                  {
                    "Depression can make simple tasks feel challenging, so give yourself credit for the effort, even if the outcome seems small. Pat yourself on the back if you are able to do even something simple as brushing your teeth if you were not able to do it a day before.":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Beware of negative self-talk: ": true},
                  {
                    " Thoughts like “Nothing helps,” “I should be doing this anyway,” or “I used to be better at it” are common but remember that depression naturally dampens pleasure. The fact that you are doing ":
                        false
                  },
                  {"something ": true},
                  {"is a feat by itself :)": false},
                ],
              ),
              10.kh,
              const HeadingProvider(content: "Frequently asked questions"),
              10.kh,
              FaqQuestions(header: "FAQ's", questions: controller.faqList),
            ],
          ),
        ),
      ),
    );
  }
}
