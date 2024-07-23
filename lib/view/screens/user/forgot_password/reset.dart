import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = Get.find<LoginController>();

    return Scaffold(
      appBar: AppBar(
        leading: backButton(context),
        title: Text(
          'Forgot Password',
          style: TextStyle(color: kSecondaryColor, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: DEFAULT_PADDING,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MyTextField(
              labelText: 'Email',
              hintText: 'example@gmail.com',
              controller: loginController.emailController,
            ),
            SizedBox(height: 20),
            Obx(() {
              return Column(
                children: [
                  loginController.isLoadingSendReset.value
                      ? CircularProgressIndicator()
                      : MyButton(
                          onPressed: () async {
                            bool success =
                                await loginController.sendResetLink();
                            if (success) {
                              Get.snackbar(
                                  'Success', 'Reset link sent to your email');
                              // Get.offNamed(AppLinks.login);
                            } else {
                              Get.snackbar(
                                  'Error', 'Failed to send reset link');
                            }
                          },
                          text: 'Send Reset Link',
                          textSize: 14,
                          haveRoundedEdges: true,
                          // child: loginController.isSendingLink.value
                          //     ? CircularProgressIndicator(
                          //         valueColor: AlwaysStoppedAnimation<Color>(
                          //             Colors.white),
                          //       )
                          //     : null,
                        ),
                  if (loginController.isSendingLink.value)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        'Next resend link in ${loginController.canResendLinkIn.value} seconds',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
