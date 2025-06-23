import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s10/t1m1s10_controller.dart';
import 'package:research_app/components/SUD_Scale/sudScale.dart';
import 'package:research_app/components/admin_Suds/admin_suds.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s10 extends StatelessWidget {
  T1m1s10({super.key});

  final T1m1s10Controller controller = Get.put(T1m1s10Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: CustomAppBar2(
        titleText: "Let's Do a Final check-in!",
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
              Get.toNamed(Routes.t1M1S11);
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
              // const ContentProvider(
              //     content:
              //         ""),
              // 10.kh,
              // const Center(child: HeadingProvider(content: "-Administer SUDS again.-")),
              // 20.kh,
              SudScale(
                  sudContent:
                      "You have completed the activity! Let's see how your current distress level is. Just rate whatever you feel closest to- no need to be too precise about it."),
              20.kh,
              Obx(() {
                return controller.scaleChanged.value
                    ? GetBuilder<T1m1s10Controller>(builder: (_) {
                        return controller.isLower
                            ? AdminSuds(
                                isLower: controller.isLower,
                              )
                            : (controller.isHigher
                                ? AdminSuds(
                                    isHigher: controller.isHigher,
                                  )
                                : AdminSuds(
                                    isSame: controller.isSame,
                                  ));
                      })
                    : const SizedBox();
              }),
            ],
          ),
        ),
      ),
    );
  }
}
