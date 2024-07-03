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
    final ValueNotifier<bool> _isPasswordVisible = ValueNotifier<bool>(false);
    final ValueNotifier<bool> _isConfirmPasswordVisible =
        ValueNotifier<bool>(false);

    return GetBuilder<SignUpController>(
      init: SignUpController(),
      builder: (signUpController) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Sign Up'),
          ),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      ListView(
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
                            valueListenable: _isPasswordVisible,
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
                                    _isPasswordVisible.value =
                                        !isPasswordVisible;
                                  },
                                ),
                              );
                            },
                          ),
                          ValueListenableBuilder<bool>(
                            valueListenable: _isConfirmPasswordVisible,
                            builder: (context, isConfirmPasswordVisible, child) {
                              return MyTextField(
                                labelText: 'Confirm Password',
                                hintText: '**********',
                                obSecure: !isConfirmPasswordVisible,
                                controller:
                                    signUpController.confirmPasswordController,
                                bottomPadding: 30,
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    isConfirmPasswordVisible
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                  onPressed: () {
                                    _isConfirmPasswordVisible.value =
                                        !isConfirmPasswordVisible;
                                  },
                                ),
                              );
                            },
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: signUpController.haveTermsAccepted,
                                onChanged: (value) {
                                  signUpController.termsHasBeenAccepted();
                                },
                              ),
                              GestureDetector(
                                onTap: () {
                                  signUpController.termsHasBeenAccepted();
                                },
                                child: Text('I accept the terms and conditions'),
                              ),
                            ],
                          ),
                          MyButton(
                            onPressed: () {
                              signUpController.register();
                            },
                            text: 'Sign Up',
                            textSize: 14,
                            haveRoundedEdges: true,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Image.asset(
                "assets/images/sign_up_photo.png",
                fit: BoxFit.cover,
                width: double.infinity,
                height: 250,
              ),
            ],
          ),
        );
      },
    );
  }
}
