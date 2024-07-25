import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_management_app/view/screens/launch/splash_screen.dart';

Widget backButton(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.only(left: 10),
    child: IconButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        // FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();

        Get.back();
      },
      icon: Container(
        height: 40,
        width: 40,
        decoration: iconBg,
        child: Center(
          child: Image.asset(
            kArrowBack,
            width: 24,
          ),
        ),
      ),
    ),
  );
}

Widget backToSplashScreen() {
  return Padding(
    padding: const EdgeInsets.only(left: 10),
    child: IconButton(
      padding: EdgeInsets.zero,
      onPressed: () => Get.to(() => SplashScreen()),
      icon: Container(
        height: 40,
        width: 40,
        decoration: iconBg,
        child: Center(
          child: Image.asset(
            kArrowBack,
            width: 24,
          ),
        ),
      ),
    ),
  );
}
