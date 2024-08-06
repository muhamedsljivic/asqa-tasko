import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/profile_resuable_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/controller/login_controller/login_controller.dart'; // Dodano

class EProfile extends StatelessWidget {
  const EProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final loginController =
        Get.find<LoginController>(); // Dohvaćanje kontrolera

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        // leading: backButton(),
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
                ClipRRect(
                  borderRadius: RadiusHandler.radius100,
                  child: Image.asset(
                    'assets/images/user.png',
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                // Positioned(
                //   bottom: 0,
                //   right: 10,
                //   child: Image.asset(
                //     kAddButtonIcon,
                //     height: 18,
                //   ),
                // ),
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
          MyText(
            text: loginController.emailVerified.value
                ? 'Verified'
                : "Not verified",
            align: TextAlign.center,
            size: 10,
            color:
                loginController.emailVerified.value ? Colors.green : Colors.red,
          ),
          const SizedBox(
            height: 30,
          ),

          const SizedBox(
            height: 30,
          ),
          Obx(() => ProfileTiles(
                icon: kDocumentIcon,
                iconSize: 17,
                title: 'Resend Verification',
                bgColor: kSecondaryColor,
                onTap: loginController.isSendingLink.value ||
                        loginController.canResendLinkIn.value > 0
                    ? null
                    : () async {
                        await loginController.resendVerificationLink();
                      },
              )),
          Obx(() {
            if (loginController.isSendingLink.value) {
              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  'Next resend link in ${loginController.canResendLinkIn.value} seconds',
                  style: TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              );
            }
            return SizedBox.shrink();
          }),
          ProfileTiles(
            icon: kEditIcon,
            iconSize: 17,
            title: 'Edit profile',
            bgColor: kSecondaryColor,
            onTap: () => Get.toNamed(AppLinks.eProfileEdit),
          ),
          // ProfileTiles(
          //   icon: kReportIcon,
          //   iconSize: 18,
          //   title: 'Report',
          //   bgColor: kGreenColor,
          //   onTap: () => Get.toNamed(AppLinks.report),
          // ),

          // ProfileTiles(
          //   icon: kAlarmClock,
          //   iconSize: 19,
          //   haveNotificationButton: true,
          //   title: 'Notification settings',
          //   bgColor: kYellowColor,
          //   onTap: () {},
          // ),
          ProfileTiles(
            icon: kLogoutIcon,
            iconSize: 18,
            title: 'Log out',
            bgColor: kSecondaryColor,
            onTap: () => loginController.logout(), // Call logout method here
          ),
          const SizedBox(
            height: 80,
          ),
        ],
      ),
    );
  }
}
