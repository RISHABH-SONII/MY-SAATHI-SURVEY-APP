import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/login_module/login_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import '../../appTheme/appColors.dart';

class Login extends StatelessWidget {
  Login({super.key});

  final LoginController controller = Get.put(LoginController());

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
                      width: MediaQuery.of(context).size.width *
                          2, // 80% of screen width
                      height: MediaQuery.of(context).size.height *
                          0.25, // 40% of screen height
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  const ContentProvider(
                      content: "Login",
                      color: themeColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 17.5),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  CommonTextField(
                    isPadding: true,
                    controller: controller.userEmailController,
                    keyboardType: TextInputType.text,
                    hintText: "Enter your email",
                    maxLines: 1,
                    prefixIconName: Icons.account_circle_outlined,
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 40,
                  ),
                  Obx(
                    () => CommonTextField(
                      isPadding: true,
                      controller: controller.passwordController,
                      isObscure: controller.showPassword.value,
                      hintText: "Enter Password",
                      prefixIconName: Icons.lock_outline,
                      suffixIconName: Icons.visibility_off,
                      maxLines: 1,
                      keyboardType: TextInputType.text,
                      isSuffixVisible: controller.showPassword.value,
                      changeVisibilityStatus:
                          controller.changeShowPasswordStatus,
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 15,
                  ),
                  Column(
                    children: [
                      Obx(() {
                        final onLoginTap = controller.showLoader.value
                            ? (){}
                            : () async {
                          FocusScope.of(context).unfocus();
                          await controller.verifyAndLogin();
                        };
                        return
                        GestureDetector(
                          onTap: onLoginTap,
                          child: Container(
                            width: double.infinity,
                            height: 45,
                            decoration: BoxDecoration(
                              boxShadow: const [
                                BoxShadow(
                                  color: Colors.grey,
                                  blurRadius: 5,
                                ),
                              ],
                              color: themeColor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Obx(
                                  () =>
                              controller.showLoader.value
                                  ? const Center(
                                child: Padding(
                                  padding: EdgeInsets.all(5.0),
                                  child: SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: scaffoldColor,
                                      strokeWidth: 2.5,
                                    ),
                                  ),
                                ),
                              )
                                  : CommonButton(
                                isIcon: true,
                                iconName: Icons.login,
                                btnText: "Login",
                                onTap: onLoginTap,
                              ),
                            ),
                          ),
                        );
                      }
                      ),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 40,
                      ),
                      InkWell(
                          onTap: () {
                            Get.toNamed(Routes.forgetPage, arguments: "");
                          },
                          child: ContentProvider(
                            content: "Forget Password",
                            color: themeColor,
                            fontSize: MediaQuery.of(context).size.height / 55,
                            fontWeight: FontWeight.w500,
                          )),
                      SizedBox(
                        height: MediaQuery.of(context).size.height / 40,
                      ),
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "New User?",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                letterSpacing: 0,
                                color: contentTextColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            WidgetSpan(
                              child: 5.kw,
                            ),
                            TextSpan(
                              recognizer: TapGestureRecognizer()
                                ..onTap = () {
                                  Get.toNamed(Routes.signUp);
                                },
                              text: "Create Account",
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                letterSpacing: 0,
                                color: themeColor,
                                fontWeight: FontWeight.w800,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
