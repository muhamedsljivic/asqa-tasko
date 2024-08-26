import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/controller/sign_up_controller/sign_up_controller.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignUp extends StatelessWidget {
  const SignUp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SignUpController>(
      init: SignUpController(),
      builder: (signUpController) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Sign Up'),
          ),
          body: ListView(
            shrinkWrap: true,
            padding: DEFAULT_PADDING,
            physics: const BouncingScrollPhysics(),
            children: [
              MyTextField(
                labelText: 'Name',
                hintText: 'John',
                controller: signUpController.nameController,
              ),
              MyTextField(
                labelText: 'Last Name',
                hintText: 'Smith',
                controller: signUpController.lastNameController,
              ),
              MyTextField(
                labelText: 'Email',
                hintText: 'example@gmail.com',
                controller: signUpController.emailController,
              ),
              ValueListenableBuilder<bool>(
                valueListenable: signUpController.isPasswordVisible,
                builder: (context, isPasswordVisible, child) {
                  return MyTextField(
                    labelText: 'Password',
                    hintText: '**********',
                    obSecure: !isPasswordVisible,
                    controller: signUpController.passwordController,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        signUpController.togglePasswordVisibility();
                      },
                    ),
                  );
                },
              ),
              ValueListenableBuilder<bool>(
                valueListenable: signUpController.isConfirmPasswordVisible,
                builder: (context, isConfirmPasswordVisible, child) {
                  return MyTextField(
                    labelText: 'Confirm Password',
                    hintText: '**********',
                    obSecure: !isConfirmPasswordVisible,
                    controller: signUpController.confirmPasswordController,
                    suffixIcon: IconButton(
                      icon: Icon(
                        isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        signUpController.toggleConfirmPasswordVisibility();
                      },
                    ),
                    bottomPadding: 30,
                  );
                },
              ),
              Row(
                children: [
                  Checkbox(
                    value: signUpController.haveTermsAccepted,
                    activeColor: kSecondaryColor,
                    onChanged: (value) {
                      signUpController.termsHasBeenAccepted();
                    },
                  ),
                  GestureDetector(
                    onTap: () {
                      signUpController.termsHasBeenAccepted();
                    },
                    child: const Text('I accept the terms and conditions'),
                  ),
                ],
              ),
              Obx(() {
                return signUpController.isLoading.value
                    ? const Center(child: CircularProgressIndicator())
                    : MyButton(
                        onPressed: () {
                          signUpController.register();
                        },
                        text: 'Sign Up',
                        textSize: 14,
                        haveRoundedEdges: true,
                      );
              }),
            ],
          ),
        );
      },
    );
  }
}
