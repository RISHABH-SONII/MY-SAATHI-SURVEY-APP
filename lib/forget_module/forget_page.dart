import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/custom_appBar.dart';
import 'package:research_app/forget_module/forget_controller.dart';

class ForgetPage extends StatelessWidget {
  ForgetPage({super.key});
  final ForgetController controller = Get.put(ForgetController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          appBar:  const CustomAppBar(titleText: "Forget Password",isArrowBack: true,),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  CommonTextField(
                    hintText: "Enter Your Email",
                    controller: controller.emailController,
                  ),
                  CommonButton(btnText: "Reset Password", onTap: (){
                    controller.verifyAndLogin(controller.emailController.text.trim());
                  })
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
