import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s11/t1m4s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m4s11 extends StatelessWidget {
  T1m4s11({super.key});
  final T1m4s11Controller controller = Get.put(T1m4s11Controller());
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar2(
          titleText: "Take a Moment to Reflect..",
          isArrowBack: true,
          actionIconName: Icons.home,
          actionOnTap: () {
            Get.offAllNamed(Routes.dashBoardScreen);
          },
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16.0,right: 16.0,bottom: 16.0),
          child: CommonButton(
            btnText: "Next",
            onTap: () async{
              if(controller.userId != null && controller.activityDocRef != null){
                await controller.screenTimeService.logScreenExit(activityDocRef: controller.activityDocRef!);
                Get.toNamed(Routes.t1M4S12);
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
              Obx(
              () => ContentProvider(
                    content: 'Great job, ${controller.userName.value.capitalizeFirst}! Every time you accept your feelings and still take a tiny step forward, you’re rewiring your habit from avoid to approach. Over time, these little wins add up!'
                ),
              ),
              10.kh,
              const ContentProvider(
                content: "It's okay to feel nervous or worried, you just have to use the tools at your disposal to do your thing anyway. You may then observe how these worries stop persisting when attention is taken away from them.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
