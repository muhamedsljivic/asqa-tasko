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
            title: Text('Sign Up'),
          ),
          body: SingleChildScrollView(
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
                    MyTextField(
                      labelText: 'Password',
                      hintText: '**********',
                      obSecure: true,
                      controller: signUpController.passwordController,
                    ),
                    MyTextField(
                      labelText: 'Confirm Password',
                      hintText: '**********',
                      obSecure: true,
                      controller: signUpController.confirmPasswordController,
                      bottomPadding: 30,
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
                Image.asset(
                  "assets/images/sign_up_photo.png",
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
