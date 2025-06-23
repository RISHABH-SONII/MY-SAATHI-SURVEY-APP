import 'package:flash_card/flash_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s5/t1m1s5_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s5 extends StatelessWidget {
  T1m1s5({super.key});

  final T1m1s5Controller controller = Get.put(T1m1s5Controller());

  List<FlashCard> getFlashCards(BuildContext context) {
    return controller.flashCardData.map((data) {
      return FlashCard(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 1.8,
        key: Key(data.title),
        backWidget: () => Container(
          alignment: Alignment.centerLeft,
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: scaffoldColor,
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(2, 2),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ...data.examples.map((example) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("• ", style: TextStyle(fontSize: 15)),
                        // Bullet point
                        Expanded(
                          child: Text(
                            example,
                            textAlign: TextAlign.start,
                            style: const TextStyle(
                                fontWeight: FontWeight.normal, fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
        frontWidget: () => Container(
          padding:
              const EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: CupertinoColors.activeBlue, width: 1),
            color: themeColor,
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(2, 2),
              )
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Center(
                  child: ContentProvider(
                content: data.title,
                align: TextAlign.justify,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              )),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadingProvider(
                      content: "What it is & why it happens:",
                      fontSize: 14,
                    ),
                    5.kh,
                    ContentProvider(
                      content: data.description,
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      letterSpacing: 0,
                      align: TextAlign.justify,
                      color: scaffoldColor,
                    ),
                  ],
                ),
              ),
              SizedBox(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const HeadingProvider(
                      content: "How to counter it:",
                      fontSize: 14,
                    ),
                    5.kh,
                    ContentProvider(
                      content: data.counterStrategy,
                      fontSize: 13,
                      fontWeight: FontWeight.normal,
                      letterSpacing: 0,
                      align: TextAlign.justify,
                      color: scaffoldColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final flashCards = getFlashCards(context); // Generate list once

    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Identifying Thought Traps",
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
        padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 10),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t1M1S6);
            }else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: ListView(children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: ContentProvider(
            content:
                "Take a look at these cards. Click on the ones that seem close to your regular thoughts that at times pop into your head.",
          ),
        ),
        ...flashCards.map((cards) => Padding(
              padding: const EdgeInsets.only(bottom: 2.0),
              child: cards,
            )),
      ]),
    );
  }
}
