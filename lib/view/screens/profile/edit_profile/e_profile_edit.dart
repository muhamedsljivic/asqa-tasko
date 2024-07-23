import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class EProfileEdit extends StatelessWidget {
  const EProfileEdit({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.put(ProfileController());

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Edit Profile',
      ),
      body: ListView(
        padding: DEFAULT_PADDING,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        children: [
          const SizedBox(
            height: 20,
          ),
          Center(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: RadiusHandler.radius100,
                  child: Image.asset(
                    'assets/images/user.png',
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 10,
                  child: Image.asset(
                    kAddButtonIcon,
                    height: 18,
                  ),
                ),
              ],
            ),
          ),
          MyText(
            text: 'Change profile picture',
            align: TextAlign.center,
            paddingTop: 15.0,
            paddingBottom: 40.0,
          ),
          CustomTextField(
            labelText: 'Your first name',
            hintText: 'example : Gustavo',
            controller: profileController.nameController,
          ),
          CustomTextField(
            labelText: 'Your last name',
            hintText: 'example : Dias',
            controller: profileController.lastNameController,
          ),
          CustomTextField(
            labelText: 'Your email address',
            hintText: 'email123@gmail.com',
            controller: profileController.emailController,
          ),
          // CustomTextField(
          //   labelText: 'Your password',
          //   hintText: '**********',
          //   obSecure: true,
          //   controller: profileController.passwordController,
          //   haveSuffixIcon: true,
          // ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        elevation: 0,
        child: SizedBox(
          height: 70,
          child: Center(
            child: SizedBox(
              width: Get.width * 0.8,
              child: Obx(() => MyButton(
                    haveCustomElevation: true,
                    onPressed: () => profileController.updateUserProfile(),
                    text: profileController.isLoading.value
                        ? 'Saving...'
                        : 'Save profile',
                    textSize: 14,
                  )),
            ),
          ),
        ),
      ),
    );
  }
}
