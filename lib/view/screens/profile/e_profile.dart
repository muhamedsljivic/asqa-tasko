import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/profile_resuable_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart';

class EProfile extends StatelessWidget {
  const EProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loginController = Get.find<LoginController>();

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(Icons.abc),
        title: MyText(
          text: 'TASKO',
          size: 26,
          weight: FontWeight.w600,
          color: kSecondaryColor,
        ),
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
                  String? profilePictureUrl =
                      loginController.profilePictureUrl.value;

                  print("PIC URL ${profilePictureUrl}");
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
                        : Image.asset(
                            'assets/images/user.png',
                            height: 100,
                            width: 100,
                            fit: BoxFit.cover,
                          ),
                  );
                }),
              ],
            ),
          ),
          Obx(() => MyText(
                paddingTop: 20,
                align: TextAlign.center,
                text:
                    '${loginController.userName.value} ${loginController.lastName.value}',
                size: 16,
                weight: FontWeight.w500,
              )),
          MyText(
            align: TextAlign.center,
            text: loginController.email.value,
            size: 12,
          ),
          Obx(() => MyText(
                text: loginController.emailVerified.value
                    ? 'Verified'
                    : "Not verified",
                align: TextAlign.center,
                size: 10,
                color: loginController.emailVerified.value
                    ? Colors.green
                    : Colors.red,
              )),
          const SizedBox(
            height: 30,
          ),
          const SizedBox(
            height: 30,
          ),
          Obx(() {
            if (!loginController.emailVerified.value) {
              return Column(
                children: [
                  ProfileTiles(
                    icon: kDocumentIcon,
                    iconSize: 20, // Adjust the icon size
                    title: 'Resend Verification',
                    bgColor: kSecondaryColor,
                    onTap: loginController.isSendingLink.value ||
                            loginController.canResendLinkIn.value > 0
                        ? null
                        : () async {
                            await loginController.resendVerificationLink();
                          },
                  ),
                  if (loginController.isSendingLink.value)
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: Text(
                        'Next resend link in ${loginController.canResendLinkIn.value} seconds',
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                    ),
                ],
              );
            } else {
              return SizedBox.shrink();
            }
          }),
          ProfileTiles(
            icon: kEditIcon,
            iconSize: 17,
            title: 'Edit profile',
            bgColor: kSecondaryColor,
            onTap: () => Get.toNamed(AppLinks.eProfileEdit),
          ),
          ProfileTiles(
            icon: kLogoutIcon,
            iconSize: 18,
            title: 'Log out',
            bgColor: kSecondaryColor,
            onTap: () => loginController.logout(),
          ),
          const SizedBox(
            height: 80,
          ),
        ],
      ),
    );
  }
}
