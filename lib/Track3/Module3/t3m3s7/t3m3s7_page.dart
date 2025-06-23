import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s7/t3m3s7_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m3s7 extends StatelessWidget {
  T3m3s7({super.key});

  final T3m3s7Controller controller = Get.put(T3m3s7Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "I: Intense, Safe Sensations",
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
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                  singleAnswer: controller.answer1.text,
                );
                Get.toNamed(Routes.t3M3S8);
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
                ContentProvider(
                  content: controller.screenQuestion,
                ),
                10.kh,
                CommonTextField(
                  controller: controller.answer1,
                  onChanged: (value) => controller.answer1.text = value,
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
                // Obx(
                //   () => DropdownButton2<String>(
                //     underline: const SizedBox(),
                //     isExpanded: true,
                //     hint: const Text(
                //         "I excuse myself for a minute to step outside So I could splash cold water on my face.",
                //         style: TextStyle(
                //             color: boxShadowColor,
                //             fontStyle: FontStyle.italic,
                //             fontSize: 13)),
                //     value: controller.sensoryActivities.contains(
                //             controller.selectedSensoryActivities.value)
                //         ? controller.selectedSensoryActivities.value
                //         : null,
                //     items: controller.sensoryActivities.map((String item) {
                //       return DropdownMenuItem<String>(
                //           value: item,
                //           child: Text(item,
                //               style: smallTextRegular.copyWith(
                //                   color: Colors.black,
                //                   fontWeight: FontWeight.normal,
                //                   fontSize: 15)));
                //     }).toList(),
                //     onChanged: (String? newValue) {
                //       if (newValue != null) {
                //         controller.selectedSensoryActivities.value = newValue;
                //         controller.answer1.text = newValue;
                //       }
                //     },
                //     buttonStyleData: ButtonStyleData(
                //       elevation: 0,
                //       padding: const EdgeInsets.symmetric(
                //           horizontal: 0, vertical: 2.5),
                //       decoration: BoxDecoration(
                //         boxShadow: const [
                //           BoxShadow(color: boxShadowColor, blurRadius: 5)
                //         ],
                //         borderRadius:
                //             const BorderRadius.all(Radius.circular(8)),
                //         border: Border.all(color: boxShadowColor, width: 1),
                //         color: Colors.white,
                //       ),
                //     ),
                //     dropdownStyleData: const DropdownStyleData(
                //       maxHeight: 350,
                //       isOverButton: true,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.all(Radius.circular(8)),
                //         color: Colors.white,
                //         // gradient: leaveBalance
                //       ),
                //     ),
                //     dropdownSearchData: DropdownSearchData<String>(
                //       searchController: controller.answer1,
                //       searchInnerWidgetHeight: 50,
                //       searchInnerWidget: Container(
                //           height: 60,
                //           padding: const EdgeInsets.only(
                //             top: 8,
                //             bottom: 4,
                //             right: 8,
                //             left: 8,
                //           ),
                //           child: CommonTextField(
                //             controller: controller.answer1,
                //             isExpands: true,
                //             maxLines: null,
                //             hintText: 'Search',
                //             suffixIconName: Icons.search,
                //             isPassword: false,
                //           )),
                //       searchMatchFn: (item, searchValue) {
                //         return item.value
                //             .toString()
                //             .toLowerCase()
                //             .contains(searchValue.toLowerCase());
                //       },
                //     ),
                //   ),
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _exampleBuilder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: controller.sensoryActivities.map((entry){
        return _bulletPointMaker("",
            entry,
            isDot: true);
      }).toList(),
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
}
