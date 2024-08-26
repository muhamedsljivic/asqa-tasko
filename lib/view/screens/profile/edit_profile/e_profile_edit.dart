import 'package:shared_preferences/shared_preferences.dart';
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

class EProfileEdit extends StatefulWidget {
  const EProfileEdit({Key? key}) : super(key: key);

  @override
  State<EProfileEdit> createState() => _EProfileEditState();
}

class _EProfileEditState extends State<EProfileEdit> {
  final ProfileController profileController = Get.put(ProfileController());
  final loginController = Get.find<LoginController>();
  @override
  void initState() {
    super.initState();
    profileController.fetchUserProfile();
  }

  @override
  Widget build(BuildContext context) {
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
                  String displayPicture = profileController
                          .tempProfilePicturePath.value.isNotEmpty
                      ? profileController.tempProfilePicturePath.value
                      : profileController.profilePicturePath.value.isNotEmpty
                          ? profileController.profilePicturePath.value
                          : loginController.profilePictureUrl.value;

                  String profilePictureUrl =
                      loginController.profilePictureUrl.value;
                  return profileController
                          .tempProfilePicturePath.value.isNotEmpty
                      ? ClipRRect(
                          borderRadius: RadiusHandler.radius100,
                          child: Image.file(
                            File(displayPicture),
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
                          ),
                        )
                      : ClipRRect(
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
                              : (profileController
                                      .profilePicturePath.value.isNotEmpty
                                  ? Image.file(
                                      File(profileController
                                          .profilePicturePath.value),
                                      height: 100,
                                      width: 100,
                                      fit: BoxFit.cover,
                                      errorBuilder:
                                          (context, error, stackTrace) {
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
            controller: profileController
                .nameController.value, // Access the controller using .value
          ),
          CustomTextField(
            labelText: 'Your last name',
            hintText: 'example : Dias',
            controller: profileController
                .lastNameController.value, // Access the controller using .value
          ),
          CustomTextField(
            labelText: 'Your email address',
            hintText: 'email123@gmail.com',
            controller: profileController
                .emailController.value, // Access the controller using .value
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
                    onPressed: () async {
                      if (!loginController.emailVerified.value) {
                        Get.snackbar(
                            "Error", "You have to verify your email first");
                      } else if (!profileController.isLoading.value) {
                        profileController.updateUserProfile();
                        if (profileController
                            .tempProfilePicturePath.value.isNotEmpty) {
                          profileController.updateProfilePicture(File(
                              profileController.tempProfilePicturePath.value));
                        }
                      }
                      if (loginController.emailVerified.value) {
                        SharedPreferences prefs =
                            await SharedPreferences.getInstance();
                        String? token = prefs.getString('token');
                        print("TOKENN ${token}");
                        await loginController.getUserInfo(
                            token!, profileController.id.value);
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
