import 'package:task_management_app/controller/login_controller/login_controller.dart';
import 'package:task_management_app/view/screens/calendar/calendar.dart';
import 'package:task_management_app/constant/app_colors.dart';
import 'package:task_management_app/constant/app_images.dart';
import 'package:task_management_app/constant/app_styling.dart';
import 'package:task_management_app/view/widget/my_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'back_button.dart';

// ignore: must_be_immutable
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  CustomAppBar({
    Key? key,
    this.title,
  }) : super(key: key);
  String? title;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: true,
      leading: backButton(), // fixati ovo
      title: MyText(
        text: '$title',
        weight: FontWeight.w500,
        color: kBlackColor2,
        size: 14,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}

// ignore: must_be_immutable
class CustomAppBarWithLogo extends StatelessWidget
    implements PreferredSizeWidget {
  const CustomAppBarWithLogo({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final LoginController loginController = Get.find<LoginController>();
    return AppBar(
      centerTitle: true,
      leading: Icon(
        Icons.abc,
      ),
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/hc_icon.png',
            height: 25,
          ),
          SizedBox(width: 5),
          Obx(() => Text(
                '${loginController.userCredits.value.toStringAsFixed(0)}',
                style: TextStyle(
                  color: kSecondaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                overflow: TextOverflow.ellipsis,
              )),
        ],
      ),

      // actions: [
      //   Padding(
      //     padding: const EdgeInsets.only(right: 10),
      //     child: Center(
      //       child: IconButton(
      //         onPressed: () => Get.to(const Calendar()),
      //         padding: EdgeInsets.zero,
      //         icon: Container(
      //           height: 40,
      //           width: 40,
      //           decoration: iconBg,
      //           child: Center(
      //             child: Image.asset(
      //               kCalendarIcon,
      //               height: 20,
      //             ),
      //           ),
      //         ),
      //       ),
      //     ),
      //   ),
      // ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(60);
}
