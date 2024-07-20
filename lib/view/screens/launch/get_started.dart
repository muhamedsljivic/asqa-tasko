import 'package:task_management_app/config/routes/routes.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/view/widget/my_button.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: Get.height,
        width: Get.width,
        padding: const EdgeInsets.symmetric(
          horizontal: 30,
        ),
        decoration: BoxDecoration(
          color: kSecondaryColor,
          image: DecorationImage(
            image: AssetImage(
              'assets/images/circle_bg.png',
            ),
            fit: BoxFit.fitWidth,
            alignment: Alignment(0, 0),
            colorFilter: ColorFilter.mode(
              kSecondaryColor,
              BlendMode.srcIn,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(
              height: 30,
            ),
            Expanded(
              flex: 6,
              child: Image.asset(
                kGetStartedImage,
                width: Get.width,
              ),
            ),
            Expanded(
              flex: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      MyText(
                        text: 'Manage Your Daily Tasks',
                        size: 24,
                        weight: FontWeight.w500,
                        color: kPrimaryColor,
                        paddingBottom: 10.0,
                      ),
                      MyText(
                        text:
                            'You can organize your daily projects and tasks on a regular basis and manage your time well and neatly.',
                        weight: FontWeight.w300,
                        color: kPrimaryColor,
                      ),
                    ],
                  ),
                  Container(
                    width: Get.width,
                    child: MyButton(
                      btnBgColor: kPrimaryColor,
                      onPressed: () => Get.toNamed(AppLinks.login),
                      haveRoundedEdges: true,
                      textColor: kSecondaryColor,
                      text: 'Get Started',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
