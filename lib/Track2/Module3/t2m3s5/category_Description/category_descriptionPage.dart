import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/Track2/Module3/t2m3s5/category_Description/category_description_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class CategoryDescriptionPage extends StatelessWidget {
  CategoryDescriptionPage({super.key});

  final CategoryDescriptionController controller =
      Get.put(CategoryDescriptionController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "${controller.mainDescription}",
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
          btnText: "Continue",
          onTap: () async {
            if (controller.userId != null) {
              await controller.saveDataToFireStore();
              // await controller.screenTimeService
              //     .logScreenExit(activityDocRef: controller.activityDocRef!);
            }
            Get.back(result: {
              'question': controller.screenQuestion,
              'answer': controller.answer1.text.toString(),
              'categoryName': controller.mainDescription,
            });
            controller.reset();
            // Get.toNamed(Routes.t2M3S5);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentProvider(
                content: controller
                        .valueAreaDescriptions[controller.mainDescription] ??
                    "No description available",
              ),
              20.kh,
              const ContentProvider(
                isBold: true,
                content: "Add your specific values",
              ),
              10.kh,
              CommonTextField(
                controller: controller.answer1,
                onChanged: (value) => controller.answer1.text = value,
                // onChanged: (value) {
                //   controller.answer1.text = value;
                // },
              ),
              20.kh,
              const Align(
                alignment: Alignment.centerLeft,
                child: ContentProvider(
                  isBold: true,
                  content: "Examples",
                ),
              ),
              5.kh,
              _exampleBuilder(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _exampleBuilder() {
    List<Map<String, String>> examples =
        controller.commonOptions[controller.mainDescription] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: examples.map((entry) {
        String boldText = entry["bold"] ?? "";
        String lightText = entry["light"] ?? "";
        return RichText(
          textAlign: TextAlign.start,
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 15,
              letterSpacing: 0,
              color: contentTextColor.withAlpha(220),
              height: 1.5,
            ),
            children: [
              TextSpan(
                text: boldText,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  letterSpacing: 0,
                  color: contentTextColor.withAlpha(220),
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const WidgetSpan(child: SizedBox(width: 8)),
              TextSpan(
                text: lightText,
                style: GoogleFonts.poppins(
                  fontSize: 15,
                  letterSpacing: 0,
                  color: contentTextColor.withAlpha(220),
                  height: 1.5,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
