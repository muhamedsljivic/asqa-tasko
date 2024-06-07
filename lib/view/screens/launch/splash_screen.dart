import 'package:task_management_app/controller/splash_controller/splash_controller.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SplashScreenController>(
      init: SplashScreenController(),
      builder: (splashScreenController) {
        return Scaffold(
          body: Container(
            height: Get.height,
            width: Get.width,
            decoration: BoxDecoration(
              color: kSecondaryColor,
            ),
            child: Center(
              child: MyText(
                text: 'TASKO',
                size: 42,
                weight: FontWeight.bold,
                color: kPrimaryColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
