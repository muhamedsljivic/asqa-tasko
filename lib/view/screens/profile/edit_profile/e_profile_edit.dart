import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/controller/profile_controller/profile_controller.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/custom_app_bar.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/my_text_field.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:io';

class EProfileEdit extends StatelessWidget {
  const EProfileEdit({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ProfileController profileController = Get.put(ProfileController());
    final loginController = Get.find<LoginController>();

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
                Obx(() {
                  // Prvo prikazujemo trenutnu profilnu sliku iz baze (ako postoji)
                  String profilePictureUrl =
                      loginController.profilePictureUrl.value;
                  return ClipRRect(
                    borderRadius: RadiusHandler.radius100,
                    child: profilePictureUrl.isNotEmpty 
                        ? Image.network(
                            profilePictureUrl,
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                'assets/images/user.png',
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              );
                            },
                          )
                        : (profileController.profilePicturePath.value.isNotEmpty
                            ? Image.file(
                                File(
                                    profileController.profilePicturePath.value),
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Image.asset(
                                    'assets/images/user.png',
                                    height: 100,
                                    width: 100,
                                    fit: BoxFit.cover,
                                  );
                                },
                              )
                            : Image.asset(
                                'assets/images/user.png',
                                height: 100,
                                width: 100,
                                fit: BoxFit.cover,
                              )),
                  );
                }),
                Positioned(
                  bottom: 0,
                  right: 10,
                  child: GestureDetector(
                    onTap: () {
                      profileController.pickImage();
                    },
                    child: Image.asset(
                      kAddButtonIcon,
                      height: 18,
                    ),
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
                    onPressed: () {
                      if (!profileController.isLoading.value) {
                        profileController.updateUserProfile();
                      }
                    },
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
