import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s8/t1m4s8_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m4s8 extends StatelessWidget {
  T1m4s8({super.key});

  final T1m4s8Controller controller = Get.put(T1m4s8Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Overcoming Avoidance",
        isArrowBack: true,
        actionIconName: Icons.home,
        actionOnTap: () {
          Get.offAllNamed(Routes.dashBoardScreen);
        },
        actionIconName2: Icons.help,
        actionOnTap2: () {
          MyFunctions.openWhatsApp(
            phoneNumber: "919674308981",
            message:
                "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Obx(() => ContentProvider(
            //       content: controller.countdown.value > 0
            //           ? "Button will be enabled in ${controller.countdown.value} seconds"
            //           : "You can proceed now!",
            //     )),
            // 10.kh,
            Obx(() => CommonButton(
                  btnText: "I am ready to move on",
                  onTap: controller.isButtonEnabled.value
                      ? () async {
                          if (controller.userId != null &&
                              controller.activityDocRef != null) {
                            await controller.screenTimeService.logScreenExit(
                                activityDocRef: controller.activityDocRef!);
                            Get.toNamed(Routes.t1M4S9);
                          }
                          else{
                            showSnackbar("Failed", "Something went wrong");
                          }
                        }
                      : null, // Disables button
                )),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                content:
                    'Now, Breathe in with the GIF. With each inhale you should feel your belly go up and with each exhale it should go down.',
              ),
              10.kh,
              const ContentProvider(
                content:
                    "Repeat as many times you need to feel calmer. As you do, gently say to yourself,",
              ),
              10.kh,
              const ContentProvider(
                isBold: true,
                content:
                    '"I see these feelings and thoughts that make me distressed... \nit’s okay to feel them... \nI will be fine and I can overcome this."',
              ),
              10.kh,
              Image.asset("assets/gif/m4Gif.gif"),
            ],
          ),
        ),
      ),
    );
  }
}
