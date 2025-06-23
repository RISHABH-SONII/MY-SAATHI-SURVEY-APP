import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s4/t3m2s4_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m2s4 extends StatelessWidget {
  T3m2s4({super.key});

  final T3m2s4Controller controller = Get.put(T3m2s4Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Widening your window Tolerance",
          isArrowBack: true,
          actionIconName: Icons.home,
          actionOnTap: () {
            Get.offAllNamed(Routes.dashBoardScreen);
          },
          actionIconName2: Icons.help,
          actionOnTap2: () {
            MyFunctions.openWhatsApp(
              phoneNumber: "919674308981",
              message: "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
            );
          },
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
          child: CommonButton(
            btnText: "Next",
            onTap: () async {
              if (controller.userId != null && controller.activityDocRef != null) {
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                  singleAnswer: controller.answer1.text,
                );
                Get.toNamed(Routes.t3M2S5);
              }
              else{
                showSnackbar("Failed", "Something went wrong");
              }
            },
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentProvider(content: controller.screenQuestion),
              20.kh,
              Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: scaffoldColor,
                      border: Border.all(color: contentTextColor.withAlpha(220), width: 1),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: ContentProvider(
                              content: "Signs of Hyperarousal",
                              fontSize: 11,
                              isBold: true,
                              align: TextAlign.start,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 35,
                          child: VerticalDivider(color: contentTextColor, width: 1),
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: ContentProvider(
                              content: "Signs of Hypoarousal",
                              fontSize: 11,
                              isBold: true,
                              align: TextAlign.start,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: scaffoldColor,
                      border: Border.all(color: contentTextColor.withAlpha(220), width: 1),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        controller.hypoarousal.length,
                            (index) {
                          final hyper = controller.hyperarousal.length > index
                              ? controller.hyperarousal[index]
                              : '';
                          final hypo = controller.hypoarousal[index];
                          return _ArousalRow(hyper: hyper, hypo: hypo);
                        },
                      ),
                    ),
                  ),
                ],
              ),
              20.kh,
              CommonTextField(
                controller: controller.answer1,
                labelText: "What are your thoughts after reading the signs above?",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ArousalRow extends StatelessWidget {
  final String hyper;
  final String hypo;

  const _ArousalRow({required this.hyper, required this.hypo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: hyper.isEmpty ? const SizedBox():_bulletPoint(hyper)),
          SizedBox(
            height: 25,
            width: 15,
            child: VerticalDivider(color: contentTextColor.withAlpha(220), width: 1),
          ),
          Expanded(child: _bulletPoint(hypo)),
        ],
      ),
    );
  }

  Widget _bulletPoint(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          content: "•",
          fontSize: 10,
          isBold: true,
        ),
        4.kw,
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1.5),
            child: ContentProvider(
              content: text,
              fontSize: 8,
              isBold: false,
            ),
          ),
        ),
      ],
    );
  }
}
