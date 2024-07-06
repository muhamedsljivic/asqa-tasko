import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/screens/user/login/login.dart';
import 'package:task_management_app/view/widget/back_button.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:task_management_app/view/widget/profile_resuable_widgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CProfile extends StatelessWidget {
  const CProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: backButton(),
        title: MyText(
          text: 'LOGO',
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
                    'assets/images/dummy_chat/user.png',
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
            paddingTop: 20,
            align: TextAlign.center,
            text: 'Halco',
            size: 16,
            weight: FontWeight.w500,
          ),
          MyText(
            align: TextAlign.center,
            text: 'UI UX Designer',
            size: 12,
          ),
          const SizedBox(
            height: 30,
          ),
          Center(
            child: SizedBox(
              width: Get.width * 0.5,
              child: MyButton(
                onPressed: () => Get.toNamed(AppLinks.cProfileEdit),
                text: 'Edit Profile',
              ),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          ProfileTiles(
            icon: kMemberShipIcon,
            iconSize: 17,
            title: 'Upgrade membership',
            bgColor: kYellowColor,
            onTap: () => Get.toNamed(AppLinks.subscription),
          ),
          ProfileTiles(
            icon: kLanguageIcon,
            iconSize: 12,
            title: 'Language',
            bgColor: kSecondaryColor,
            onTap: () {},
          ),
          ProfileTiles(
            icon: kPersonsGreen,
            iconSize: 18,
            title: 'Get employee account',
            bgColor: kGreenColor,
            onTap: () => Get.toNamed(AppLinks.getEmployeeAccount),
          ),
          ProfileTiles(
            icon: kPersonsPurple,
            iconSize: 18,
            title: 'View employee profile',
            bgColor: kSecondaryColor,
            onTap: () => Get.toNamed(AppLinks.publicProfile),
          ),
          ProfileTiles(
            icon: kAlarmClock,
            iconSize: 19,
            haveNotificationButton: true,
            title: 'Notification settings',
            bgColor: kYellowColor,
            onTap: () {},
          ),
          
          ProfileTiles(
            icon: kLogoutIcon,
            iconSize: 18,
            title: 'Log out',
            bgColor: kSecondaryColor,
            onTap: () => Get.offAll(() => const Login()),
          ),
          const SizedBox(
            height: 80,
          ),
        ],
      ),
    );
  }
}
