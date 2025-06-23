import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/sign_up_module/sign_up_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class SignUpPage extends StatelessWidget {
  SignUpPage({super.key});

  final SignUpController controller = Get.put(SignUpController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                        color: scaffoldColor,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: const [
                          BoxShadow(color: boxShadowColor, blurRadius: 1)
                        ]),
                    child: Image.asset(
                      "assets/images/mindfulness_practices.png",
                      width: MediaQuery.of(context).size.width * 2, // 80% of screen width
                      height: MediaQuery.of(context).size.height * 0.25,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  const ContentProvider(
                    content: "Sign Up",
                      fontWeight: FontWeight.w800,
                      fontSize: 17.5,
                    color: themeColor,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  CommonTextField(
                    isPadding: true,
                    maxLines: 1,
                    prefixIconName: Icons.person,
                    hintText: "Enter Your Name",
                    controller: controller.userNameController,
                    keyboardType: TextInputType.text,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  GestureDetector(
                    onTap: () async {
                      await controller.selectCustomDate(context);
                    },
                    child: CommonTextField(
                      isPadding: true,
                      controller: controller.ageController,
                      hintText: "Enter Date of birth",
                      prefixIconName: Icons.calendar_month,
                      isEnabled: false,
                      maxLines: 1,
                      keyboardType: TextInputType.datetime,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  CommonTextField(
                    isPadding: true,
                    controller: controller.mobileNoController,
                    hintText: "Enter Mobile No.",
                    prefixIconName: Icons.phone_android,
                    keyboardType: const TextInputType.numberWithOptions(),
                    maxLines: 1,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  CommonTextField(
                    isPadding: true,
                    controller: controller.userEmailController,
                    keyboardType: TextInputType.text,
                    hintText: "Enter Your Email",
                    prefixIconName: Icons.account_circle_outlined,
                    maxLines: 1,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  Obx(
                    () => CommonTextField(
                      isPadding: true,
                      controller: controller.passwordController,
                      keyboardType: TextInputType.text,
                      hintText: "Set Password",
                      prefixIconName: Icons.lock_outline,
                      suffixIconName: Icons.visibility_off,
                      maxLines: 1,
                      isObscure: controller.showPassword.value,
                      isSuffixVisible: controller.showPassword.value,
                      changeVisibilityStatus:
                          controller.changeShowPasswordStatus,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CommonButton(
                            btnText: "Cancel",
                            onTap: () {
                              Get.back();
                            }),
                      ),
                      10.kw,
                      Expanded(
                        child: Obx(
                          () => CommonButton(
                              isLoading: controller.showLoader.value,
                              btnText: "Register",
                              onTap: controller.showLoader.value
                                  ? (){}
                                  : () async {
                                FocusScope.of(context).unfocus();
                                await controller.verifyAndSignUp();
                              },
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
